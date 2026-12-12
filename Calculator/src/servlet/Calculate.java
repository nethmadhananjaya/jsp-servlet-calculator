package servlet;

import java.math.BigDecimal;
import java.math.MathContext;

public class Calculate {

	private static final MathContext PRECISION = MathContext.DECIMAL64; // 16 digits

	private String text;
	private int pos;

	public String evaluate(String expression) {
		if (expression == null || expression.trim().isEmpty() || expression.length() > 200) {
			throw new IllegalArgumentException("Invalid input");
		}
		text = expression.replace(" ", "");
		pos = 0;
		BigDecimal result = sum();
		if (pos < text.length()) {
			throw new IllegalArgumentException("Invalid input");
		}
		if (result.signum() == 0) {
			return "0";
		}
		result = result.stripTrailingZeros();
		// Use E notation for very large or very small numbers
		return Math.abs(result.precision() - result.scale()) > 16 ? result.toString() : result.toPlainString();
	}

	// sum = product { (+|-) product }
	private BigDecimal sum() {
		BigDecimal value = product();
		while (true) {
			if (take('+')) {
				value = value.add(product(), PRECISION);
			} else if (take('-')) {
				value = value.subtract(product(), PRECISION);
			} else {
				return value;
			}
		}
	}

	// product = factor { (*|/) factor }
	private BigDecimal product() {
		BigDecimal value = factor();
		while (true) {
			if (take('*')) {
				value = value.multiply(factor(), PRECISION);
			} else if (take('/')) {
				BigDecimal divisor = factor();
				if (divisor.signum() == 0) {
					throw new IllegalArgumentException("Cannot divide by zero");
				}
				value = value.divide(divisor, PRECISION);
			} else {
				return value;
			}
		}
	}

	// factor = -factor | (sum) | number [E exponent]
	private BigDecimal factor() {
		if (take('-')) {
			return factor().negate();
		}
		if (take('(')) {
			BigDecimal value = sum();
			if (!take(')')) {
				throw new IllegalArgumentException("Missing )");
			}
			return value;
		}
		int start = pos;
		while (pos < text.length() && "0123456789.".indexOf(text.charAt(pos)) >= 0) {
			pos++;
		}
		// Allows a previous result such as 1E+20 to be used again
		if (pos > start && take('E')) {
			if (!take('+')) {
				take('-');
			}
			int digits = pos;
			while (pos < text.length() && Character.isDigit(text.charAt(pos))) {
				pos++;
			}
			if (pos - digits > 3) {
				throw new IllegalArgumentException("Number too large");
			}
		}
		try {
			return new BigDecimal(text.substring(start, pos));
		} catch (NumberFormatException e) {
			throw new IllegalArgumentException("Invalid input");
		}
	}

	private boolean take(char c) {
		if (pos < text.length() && text.charAt(pos) == c) {
			pos++;
			return true;
		}
		return false;
	}
}
