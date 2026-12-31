// GENERATED from 4904633.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(4904633, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon this card as an Effect Monster (Spellcaster/DARK/Level 9/ATK 1450/DEF 1950). (This card is also still a Trap.) If Summoned this way, you can substitute this monster for 1 Fusion Material that lists an Attribute, on a \"Shaddoll\" Fusion Monster Card.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 2,
    event: "sent_to_grave",
    description: "If this card is sent to the GY by a card effect: You can target 1 \"Shaddoll\" Spell/Trap in your GY, except \"Shaddoll Core\"; add it to your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["shaddoll", "shaddoll core"],
          kind: "spelltrap",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Shaddoll Core" });
