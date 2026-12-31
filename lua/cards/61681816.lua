-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61681816, "Propa Gandake", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you control a monster(s) whose original Type is Beast, Insect, Plant, or Rock: You can declare 1 of those Types you control; this card becomes that declared Type.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { race = "Beast", kind = "monster" } }, g) > 0 end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card has applied this effect, also apply the following effects while it remains in the Monster Zone.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
