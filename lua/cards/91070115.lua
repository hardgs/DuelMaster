-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91070115, "Alien Telepath", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can remove 1 A-Counter from an opponent's monster to destroy 1 Spell or Trap Card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "remove", kind = "A", n = 1, sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
