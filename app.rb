require 'debug'
require "awesome_print"

class App < Sinatra::Base
    register Sinatra::Reloader

    def db
      return @db if @db

      @db = SQLite3::Database.new(DB_PATH)
      @db.results_as_hash = true

      return @db
    end

    get '/todo' do        
        @todo = db.execute('SELECT * FROM todos WHERE completed = 0')
        @finish = db.execute('SELECT * FROM todos WHERE completed = 1')
        ap @todo
        erb(:'todos/index')
    end

    get '/todo/:id' do |id| 
        @todo = db.execute('SELECT * FROM TODOS WHERE id=?',id).first
        ap @todo
        erb(:"todos/show")
    end

    post '/todo/:id/delete' do | id |
      db.execute('DELETE FROM todos WHERE id=?', id)
      redirect("/todo")
    end

     get '/todo/:id/edit' do | id |
      ap id
      @todo = db.execute('SELECT * FROM todos WHERE id=?',id).first
      erb(:"todos/edit")
    end


end
