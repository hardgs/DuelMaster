-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65541655, "Red Nova Dragon - Burning Soul", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can add 1 card from your GY to your hand, and if you do, this card gains 2000 ATK.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 2000, dur = "end_turn" })
    end,
  }
end)
