// GENERATED from 53813120.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(53813120, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can target 3 Quick-Play Spells in your GY, including a \"Radiant Typhoon\" card; apply the following effects in sequence.",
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
          names: ["radiant typhoon"],
          isQuickPlay: true,
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Shuffle them into the Deck, then draw 1 card.", "All WIND monsters you control gain 300 ATK/DEF this turn. Once per Chain, when \""], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "shuffle",
        });
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              attribute: "WIND",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          atk: 300,
          dur: "end_turn",
        });
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "negated_effects",
          dur: "permanent",
        });
      }
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 2,
    event: "destroyed",
    description: "If this card is destroyed by the effect of \"Mystical Space Typhoon\": You can Set this card.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Radiant Typhoon Mandate" });
