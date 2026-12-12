<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Calculator</title>
<style>
	body { margin: 0; min-height: 100vh; display: grid; place-items: center; background: #e9edf2; font-family: Arial, sans-serif; }
	.calc { width: min(320px, 92vw); padding: 16px; background: #1f2630; border-radius: 16px; }
	#display { box-sizing: border-box; width: 100%; padding: 16px; font-size: 30px; text-align: right; border: 0; border-radius: 8px; background: #f4f7f4; }
	#message { height: 20px; margin: 6px 2px; color: #ff8a80; text-align: right; }
	#keys { display: grid; grid-template-columns: repeat(4, 1fr); gap: 8px; }
	button { padding: 16px 0; font-size: 20px; border: 0; border-radius: 8px; background: #fff; cursor: pointer; }
	button.op { background: #ffb74d; }
	button.wide { grid-column: span 4; background: #4caf50; color: #fff; }
</style>
</head>
<body>
<div class="calc">
	<input id="display" readonly placeholder="0" aria-label="Display">
	<div id="message" role="alert"></div>
	<div id="keys">
		<button>C</button><button>(</button><button>)</button><button class="op">⌫</button>
		<button>7</button><button>8</button><button>9</button><button class="op">/</button>
		<button>4</button><button>5</button><button>6</button><button class="op">*</button>
		<button>1</button><button>2</button><button>3</button><button class="op">-</button>
		<button>0</button><button>.</button><button>±</button><button class="op">+</button>
		<button class="wide">=</button>
	</div>
</div>
<script>
	const display = document.getElementById("display");
	const message = document.getElementById("message");
	let showingResult = false;
	let busy = false;

	function press(key) {
		if (busy) return;
		message.textContent = "";
		if (key === "=") { calculate(); return; }
		if (key === "C") display.value = "";
		else if (key === "⌫") display.value = display.value.slice(0, -1);
		else if (key === "±") {
			const v = display.value;
			if (v) display.value = v.startsWith("-(") && v.endsWith(")") ? v.slice(2, -1) : "-(" + v + ")";
		} else {
			// A digit after a result starts a new calculation; an operator continues it
			if (showingResult && /[0-9.(]/.test(key)) display.value = "";
			display.value += key;
		}
		showingResult = false;
		display.scrollLeft = display.scrollWidth;
	}

	async function calculate() {
		if (!display.value) return;
		busy = true;
		try {
			const response = await fetch("CalculateServlet", {
				method: "POST",
				body: new URLSearchParams({ expression: display.value })
			});
			const text = await response.text();
			if (response.ok) { display.value = text; showingResult = true; }
			else message.textContent = response.status === 400 ? text : "Server error";
		} catch (e) {
			message.textContent = "Cannot reach the server";
		}
		busy = false;
	}

	document.getElementById("keys").addEventListener("click", e => {
		if (e.target.tagName === "BUTTON") { press(e.target.textContent); e.target.blur(); }
	});
	document.addEventListener("keydown", e => {
		if (e.ctrlKey || e.metaKey) return;
		const key = { Enter: "=", Backspace: "⌫", Escape: "C" }[e.key] || e.key;
		if (/^[0-9.+\-*\/()=⌫C]$/.test(key)) { e.preventDefault(); press(key); }
	});
</script>
</body>
</html>
