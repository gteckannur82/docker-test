import express  from "express";

import cors from "cors"


const app=express()

app.use(cors())



app.get("/hello",(req,res)=>{


    res.send("hello from server")
})


app.listen("8000",()=>console.log("running on server"))