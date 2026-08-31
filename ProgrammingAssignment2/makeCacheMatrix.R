makeCacheMatrix <- function(x = matrix()) {
  
  # Store the inverse of the matrix
  m <- NULL
  
  # Set/change the matrix
  set <- function(y) {
    x <<- y
    
    # Matrix changed, so old inverse is no longer valid
    m <<- NULL
  }
  
  # Get the matrix
  get <- function() x
  
  # Store the inverse
  setinverse <- function(inverse) m <<- inverse
  
  # Get the cached inverse
  getinverse <- function() m
  
  # Return all functions
  list(set = set,
       get = get,
       setinverse = setinverse,
       getinverse = getinverse)
}



