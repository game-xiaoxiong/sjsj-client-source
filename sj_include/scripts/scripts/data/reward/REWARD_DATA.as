package data.reward
{
   import cfg.constCFG;
   import control.data.DataSoulAvatarControl;
   import data.GameData;
   import data.SoulAvatarData;
   import data.hunterSoul.HunterData;
   import data.hunterSoul.HunterDataModel;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   
   public class REWARD_DATA
   {
      
      public static const MAP:Array = ["B","E","D","C","B","A","S","SS"];
      
      public var score_hit:int;
      
      public var score_time:int;
      
      public var score_death:int;
      
      public var score_hitnum:int;
      
      public var score_sum:int;
      
      public var hurtNum:int;
      
      public var passTime:Number;
      
      public var deathNum:int;
      
      public var hitNum:int;
      
      public var base_exp:int;
      
      public var evaluate_exp:int;
      
      public var team_exp:int;
      
      public var sum_exp:int;
      
      public var evaluateLevel:String;
      
      public var newHunterScene:int;
      
      public var newHunterSoulName:String = "";
      
      public var wineNum:int;
      
      public var memberDamageOutput:Array = new Array();
      
      public var itemList:Array = [];
      
      public var itemFlag:Array = [0,0,0,0];
      
      public var hasSelected:Boolean;
      
      public function REWARD_DATA()
      {
         super();
      }
      
      public function setData(param1:ByteArray) : void
      {
         var _loc8_:PropBaseData = null;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc14_:Object = null;
         var _loc15_:String = null;
         this.memberDamageOutput = [];
         this.score_hit = param1.readInt();
         this.score_time = param1.readInt();
         this.score_death = param1.readInt();
         this.score_hitnum = param1.readInt();
         this.score_sum = param1.readInt();
         this.evaluateLevel = MAP[this.score_sum];
         this.hitNum = param1.readUnsignedInt();
         this.deathNum = param1.readUnsignedInt();
         this.hurtNum = param1.readUnsignedInt();
         this.base_exp = param1.readUnsignedInt();
         this.evaluate_exp = param1.readUnsignedInt();
         this.team_exp = param1.readUnsignedInt();
         this.sum_exp = param1.readUnsignedInt();
         var _loc2_:int = int(param1.readUnsignedInt());
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         this.itemList = [];
         var _loc7_:int = 0;
         while(_loc7_ < _loc2_)
         {
            _loc3_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc5_ = param1.readInt();
            _loc6_ = param1.readInt();
            _loc14_ = {
               "playerId":_loc3_,
               "bossDamage":_loc4_,
               "monsterDamage":_loc5_,
               "hitnum":_loc6_
            };
            this.memberDamageOutput.push(_loc14_);
            _loc7_++;
         }
         var _loc9_:String = "";
         var _loc10_:int = param1.readByte();
         if(_loc10_ < 4)
         {
            throw new Error("发过来的奖励的物品数少于4");
         }
         _loc7_ = 0;
         while(_loc7_ < _loc10_)
         {
            _loc11_ = int(param1.readUnsignedInt());
            _loc12_ = int(param1.readUnsignedInt());
            _loc8_ = GameData.g_propList.getProp(_loc11_);
            if(_loc8_ == null)
            {
               _loc15_ = "net.protocol.pass.CallbackReceiver2";
            }
            else
            {
               if(_loc8_.ItemKind2 == constCFG.IK2_SOUL)
               {
                  _loc8_.soulBallLv = 1;
                  _loc8_.soulBallQuality = _loc12_;
               }
               else
               {
                  _loc8_.curHeapNum = _loc12_;
               }
               this.itemList.push(_loc8_);
            }
            _loc7_++;
         }
         this.wineNum = param1.readInt();
         var _loc13_:int = param1.readInt();
         this.hasSelected = false;
      }
      
      public function resetItemList(param1:int = 0, param2:int = 0, param3:int = 0) : void
      {
         var _loc4_:PropBaseData = null;
         var _loc5_:int = 0;
         this.itemFlag = [0,0,0,0];
         this.itemList.sort(this.randomSort);
         if(param1 == 0 && param2 == 0)
         {
            return;
         }
         _loc5_ = 0;
         while(_loc5_ < this.itemList.length)
         {
            _loc4_ = this.itemList[_loc5_];
            if(_loc4_.itemId == param1 && _loc4_.curHeapNum == param2)
            {
               break;
            }
            _loc5_++;
         }
         if(_loc5_ != param3)
         {
            this.itemList[_loc5_] = this.itemList[param3];
            this.itemList[param3] = _loc4_;
         }
         this.itemFlag[param3] = 1;
         this.hasSelected = true;
      }
      
      public function randomSort(param1:Object, param2:Object) : Number
      {
         return Math.random() - 0.5;
      }
      
      public function receiveNewHunterScene(param1:int) : void
      {
         var _loc3_:HunterData = null;
         var _loc4_:SoulAvatarData = null;
         var _loc5_:int = 0;
         this.newHunterScene = param1;
         this.newHunterSoulName = "";
         var _loc2_:Dictionary = HunterDataModel.getInstance().getDic(HunterDataModel.HUNTER_SOUL_NORMAL);
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.sceneID == this.newHunterScene)
            {
               _loc5_ = _loc3_.itemId;
               _loc4_ = DataSoulAvatarControl.getInstance().getSoulAvata(_loc5_);
               this.newHunterSoulName = _loc4_.name;
            }
         }
      }
      
      public function resetNewHunterScene() : void
      {
         this.newHunterScene = 0;
         this.newHunterSoulName = "";
      }
   }
}

