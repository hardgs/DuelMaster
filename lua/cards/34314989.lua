-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34314989, "Dark-Eyes Illusionist Faceless Mage", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card battles a monster, neither can be destroyed by that battle.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard this card, then activate 1 of these effects (but you can only use each effect of \"Dark-Eyes Illusionist Faceless Mage\" once per turn); \u{25cf} Place 1 \"Mind Scan\" from your hand or Deck, face-up on your field.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Add 1 other monster that mentions \"Toon World\" from your GY to your hand, then y" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "toon world" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
        kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
    end,
  }
end)
