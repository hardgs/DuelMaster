-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82661630, "Ryu-Ge Realm - Dino Domains", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can only control 1 \"Ryu-Ge Realm - Dino Domains\". \"Ryu-Ge\" monsters you control gain 300 ATK. \"Ryu-Ge\" Pendulum Monsters, and Level 10 or higher monsters whose original Type is Dinosaur, that you control, gain this effect.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Once per turn, when an effect of a monster on the field with less ATK than this " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "spelltrap", filter = { names = { "ryu-ge" }, kind = "spell", isContinuous = true }, n = { min = 1, max = 1 } }, pos = "bottom" })
        kit.op(g, { op = "negate" })
      end
    end,
  }
end)
