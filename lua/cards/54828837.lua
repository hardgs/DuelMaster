-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54828837, "Cerulean Skyfire", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "To Special Summon \"Hamon, Lord of Striking Thunder\" using its own procedure, you can also use face-down Spells you control.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "hamon, lord of striking thunder" }, race = "Thunder", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
