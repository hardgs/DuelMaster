-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88106656, "Libromancer Fireburst", function(c)
  c:continuous{
    range = { "monster" },
    description = "If this card was Ritual Summoned by using a monster(s) on the field, it cannot be destroyed by battle, also any battle damage it inflicts to your opponent is doubled.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "attack_declared",
    description = "When a monster declares an attack: You can banish 1 \"Libromancer\" Ritual Monster from your GY; this card gains 200 ATK.",
    condition = function(g) return (g.attack ~= nil) end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "libromancer" }, kind = "monster", isRitual = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
    end,
  }
end)
