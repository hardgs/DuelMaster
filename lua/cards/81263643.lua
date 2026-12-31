-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81263643, "Mystrick Hulder", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can discard 1 card; apply the following effect, depending on the type of card discarded.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Monster: Add 1 Trap from your GY to your hand.", "Spell: Add 1 monster from your GY to your hand.", "Trap: Add 1 Spell from your GY to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { kind = "trap" }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 3 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
