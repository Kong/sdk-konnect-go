package pkg

// Ptr returns a pointer to the given object.
//
//go:fix inline
func Ptr[T any](obj T) *T {
	return new(obj)
}
