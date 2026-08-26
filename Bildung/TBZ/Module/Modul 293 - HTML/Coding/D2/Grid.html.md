#HTML #Code #CSS
![[grid.png]]

```html
<!DOCTYPE html>
<html>
    <head><style> 
.grid-container{
    display : grid;
    justify-content: center;
    grid-template-columns: repeat(5, 1fr);
    grid-template-rows: repeat(5, 1fr);
    grid-gap: 10px;
    width: 100vw;
    height: 100vh;
    padding: 10px;
    
    
}

.grid-item{
   background-color: aliceblue;
    width: 90%;
    height: 100%;
    
    
}


.description{
    width: 100%;
    
}

.p-img{
    width: 100%;
}
</style></head>
    


<h1>aaa</h1>
<div class = "grid-container">
    
    <div class = "grid-item">
        <img src="https://via.placeholder.com/100x100" class ="p-img">
        <p class ="description">this</p>
    </div>

    <div class = "grid-item">
        <img src="https://via.placeholder.com/100x100" class ="p-img">
        <p class ="description">is</p>
    </div>

    <div class = "grid-item">
        <img src="https://via.placeholder.com/100x100" class ="p-img">
        <p class ="description">an</p>
    </div>

    <div class = "grid-item">
        <img src="https://via.placeholder.com/100x100" class ="p-img">
        <p class ="description">example</p>
    </div>

    <div class = "grid-item">
        <img src="https://via.placeholder.com/100x100" class ="p-img">
        <p class ="description">and</p>
    </div>

    <div class = "grid-item">
        <img src="https://via.placeholder.com/100x100" class ="p-img">
        <p class ="description">this</p>
    </div>


    <div class = "grid-item">
        <img src="https://via.placeholder.com/100x100" class ="p-img">
        <p class ="description">text</p>
    </div>

    <div class = "grid-item">
        <img src="https://via.placeholder.com/100x100" class ="p-img">
        <p class ="description">is</p>
    </div>

    <div class = "grid-item">
        <img src="https://via.placeholder.com/100x100" class ="p-img">
        <p class ="description">only</p>
    </div>

    <div class = "grid-item">
        <img src="https://via.placeholder.com/100x100" class ="p-img">
        <p class ="description">a</p>
    </div>

    <div class = "grid-item">
        <img src="https://via.placeholder.com/100x100" class ="p-img">
        <p class ="description">placeholder</p>
    </div>

    <div class = "grid-item">
        <img src="https://via.placeholder.com/100x100" class ="p-img">
        <p class ="description">.</p>
    </div>

</div>

</html>

```