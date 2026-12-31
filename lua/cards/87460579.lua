-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87460579, "Flower Cardian Lightflare", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent activates a Spell/Trap Card: You can negate the activation, and if you do, destroy that card.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this face-up Synchro Summoned card is destroyed by battle, or leaves the field because of an opponent's card effect while its owner controls it: You can Special Summon 1 \"Flower Cardian\" Synchro Monster from your Extra Deck, except \"Flower Cardian Lightflare\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "flower cardian" }, kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
