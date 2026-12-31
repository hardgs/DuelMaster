-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38391684, "Atlantis, City of the Sea Dragon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "While a monster that mentions \"Atlantis, City of the Sea Dragon\" is on the field, the Levels of all monsters in both players' hands and on the field are reduced by 1. When you Link Summon a \"Daedalus\" Link Monster, you can reduce the total number of materials by 1 (from Link Rating and from mentione",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
