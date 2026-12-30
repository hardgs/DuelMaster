card(38033121, "Dark Magician Girl", function(c)
  c:continuous{
    range = {"monster"},
    description = "Gains 300 ATK for each Dark Magician / Magician of Black Chaos in either Graveyard.",
    stat = {
      atk = function(g, t)
        local n = #g:cards{ player = "both", location = "grave", filter = function(x)
          return x.name == "Dark Magician" or x.name == "Magician of Black Chaos"
        end }
        return 300 * n
      end,
    },
  }
end)
