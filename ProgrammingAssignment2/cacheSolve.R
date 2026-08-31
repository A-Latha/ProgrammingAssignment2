cacheSolve <- function(x, ...) {
  
  # Check if the inverse is already cached
  m <- x$getinverse()
  
  # If inverse exists, return it
  if (!is.null(m)) {
    message("getting cached data")
    return(m)
  }
  
  # Get the matrix
  data <- x$get()
  
  # Calculate the inverse
  m <- solve(data, ...)
  
  # Save the inverse in the cache
  x$setinverse(m)
  
  # Return the inverse
  m
}
