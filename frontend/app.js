async function getData() {
  const res = await fetch('/api/test');
  const data = await res.json();
  document.getElementById('output').innerText = JSON.stringify(data, null, 2);
}
