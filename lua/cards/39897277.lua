-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39897277, "Elf's Light", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "A LIGHT monster equipped with this card increases its ATK by 400 points and decreases its DEF by 200 points.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
