-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77675029, "Exosister Karmael", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Xyz Summoned: You can activate this effect; during the End Phase of this turn, Set 1 \"Exosister\" Spell/Trap from your Deck, GY, or banishment.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "exosister" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a monster effect, or a Normal Spell/Trap Card (Quick Effect): You can detach all materials from this card, and if you do, the activated effect becomes \"Add 1 card from your opponent's GY to their hand\".",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
