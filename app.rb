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

end
