package main

import (
    "net/http"
    "github.com/gin-gonic/gin"
)

func main() {
    // init Gin router
    r := gin.Default()

    // Route root "/"
    r.GET("/", func(c *gin.Context) {
        c.JSON(http.StatusOK, gin.H{
            "msg": "Hello World",
        })
    })

    // Run this code at port 8080
    r.Run(":8080")
}

