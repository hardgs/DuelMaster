card(78193831, "Buster Blader", function(c)
  c:continuous{
    range = {"monster"},
    description = "Gains 500 ATK for each Dragon your opponent has on the field and in the Graveyard.",
    stat = {
      atk = function(g, t)
        local n = #g:cards{ player = "opponent", location = {"monster", "grave"}, filter = function(x) return x.race == "Dragon" end }
        return 500 * n
      end,
    },
  }
end)
