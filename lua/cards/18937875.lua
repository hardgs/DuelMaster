-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18937875, "Burning Spear", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "A FIRE monster equipped with this card increases its ATK by 400 points and decreases its DEF by 200 points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
