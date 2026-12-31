-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7617253, "Rainbow Path", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    description = "When an opponent's monster declares an attack: Send 1 \"Crystal Beast\" card from your Spell & Trap Card Zone to the Graveyard to target the attacking monster; negate the attack, then you can add 1 \"Rainbow Dragon\" or \"Rainbow Dark Dragon\" from your Deck to your hand.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "rainbow dragon", "rainbow dark dragon" }, race = "Dragon" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
