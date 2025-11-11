// Javascript code
const counter = document.querySelector(".counter-number");
async function updateCounter() {
    let response = await fetch("https://gbrf44jyxxx5hxdfrvrcsripgy0qyqdm.lambda-url.us-east-2.on.aws/");
    let data = await response.json();
    counter.innerHTML = `${data.views}`;
    
}

updateCounter();