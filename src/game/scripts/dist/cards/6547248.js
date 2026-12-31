// GENERATED from 6547248.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(6547248, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the Standby Phase: You can shuffle 3 \"Clown Crew\" cards from your GY and/or banishment into the Deck, then draw 1 card. If you Tribute Summon a monster: You can target other Spells/Traps on the field up to the number of monsters Tributed for its Tribute Summon; destroy them.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "spelltrap",
        who: "both",
        filter: {
          kind: "spelltrap",
          excludeSelf: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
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
  c.trigger({
    range: ["grave"],
    speed: 2,
    event: "sent_to_grave",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is sent to the GY, except from the field: You can place it face-up on your field.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Clown Crew New Face" });
