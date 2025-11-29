package data

import "database/sql"

type Models struct {
	Movies MovieModeler
}

func NewModels(db *sql.DB) Models {
	return Models{
		Movies: MovieModel{DB: db},
	}
}

func NewMockModels(db *sql.DB) Models {
	return Models{
		Movies: MockMovieModel{},
	}
}
