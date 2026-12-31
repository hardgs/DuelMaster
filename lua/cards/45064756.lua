-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45064756, "Rebirth Judgment", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Once per turn: You can declare 1 Monster Type; monsters in the GYs become that Type for the rest of this turn (even if this card leaves the field).",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
