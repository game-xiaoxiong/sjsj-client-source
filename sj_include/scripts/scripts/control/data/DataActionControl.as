package control.data
{
   import cfg.Global;
   import cfg.RoleBaseStateCFG;
   import cfg.constCFG;
   import cfg.staticCFG;
   import data.ActionData;
   import data.IActionDataHolder;
   import data.SceneItemData;
   import data.map.MonsterInfo;
   import flash.utils.Dictionary;
   import utils.StringUtil;
   
   public class DataActionControl implements IActionDataHolder
   {
      
      private static var g_instance:DataActionControl;
      
      private var m_actionDataDic:Dictionary;
      
      private var m_sceneItemDic:Dictionary;
      
      private var m_sceneItemDataDic:Dictionary;
      
      private var m_sceneDropItemDic:Dictionary;
      
      private var m_npcActionDataDic:Dictionary;
      
      public function DataActionControl()
      {
         super();
         if(Boolean(g_instance))
         {
            throw Error("单列!");
         }
         this.init();
      }
      
      public static function getInstance() : DataActionControl
      {
         if(g_instance == null)
         {
            g_instance = new DataActionControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         this.m_actionDataDic = new Dictionary();
         this.m_sceneItemDic = new Dictionary();
         this.m_sceneItemDataDic = new Dictionary();
         this.m_sceneDropItemDic = new Dictionary();
         this.m_npcActionDataDic = new Dictionary();
      }
      
      public function clearData() : void
      {
         this.m_actionDataDic = new Dictionary();
         this.m_sceneItemDic = new Dictionary();
         this.m_sceneItemDataDic = new Dictionary();
         this.m_sceneDropItemDic = new Dictionary();
         this.m_npcActionDataDic = new Dictionary();
      }
      
      public function getSceneItemDataCFG(param1:SceneItemData) : Boolean
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         _loc2_ = Global.g_ResourcesManager.getResXMLObject(constCFG.SCENE_ITEM_DATA);
         _loc3_ = _loc2_[param1.res_id];
         if(Boolean(_loc3_))
         {
            param1.actId = int(_loc3_.actID);
            param1.damageActId = int(_loc3_.damageActID);
            param1.isObstacle = int(_loc3_.IsObstacle);
            param1.showHP = int(_loc3_.showHp);
            param1.showRuin = int(_loc3_.showRuin);
            param1.HP = int(_loc3_.Hp);
            param1.maxHP = param1.HP;
            return true;
         }
         return false;
      }
      
      public function getSceneItemActionData(param1:int) : ActionData
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:ActionData = null;
         var _loc5_:Object = param1;
         if(this.m_sceneItemDic[_loc5_] == null)
         {
            _loc2_ = Global.g_ResourcesManager.getResXMLObject(constCFG.ACT_SCENE_ITEM);
            _loc3_ = _loc2_[_loc5_];
            if(Boolean(_loc3_))
            {
               _loc4_ = this.translateXMLtoAct(_loc3_);
               this.m_sceneItemDic[_loc5_] = _loc4_;
            }
         }
         return this.m_sceneItemDic[_loc5_];
      }
      
      public function getSceneDropItemActionData(param1:int) : ActionData
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:ActionData = null;
         if(this.m_sceneDropItemDic[param1] == null)
         {
            _loc2_ = Global.g_ResourcesManager.getResXMLObject(constCFG.ACT_SCENE_ITEM);
            _loc3_ = _loc2_[param1];
            if(Boolean(_loc3_))
            {
               _loc4_ = this.translateXMLtoAct(_loc3_);
               this.m_sceneDropItemDic[param1] = _loc4_;
            }
         }
         return this.m_sceneDropItemDic[param1];
      }
      
      private function getActionTotalTime(param1:String, param2:int, param3:int) : int
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:ActionData = this.getActionData(param1,param2,param3);
         while(_loc6_ < _loc5_.m_dIval.length)
         {
            _loc4_ += int(_loc5_.m_dIval[_loc6_]);
            _loc6_++;
         }
         return _loc4_;
      }
      
      public function translateXMLtoActionData(param1:Object, param2:int, param3:int) : ActionData
      {
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc6_:ActionData = null;
         if(param2 == -1)
         {
            _loc5_ = param1[param3];
         }
         else
         {
            _loc4_ = param1[param2];
            if(_loc4_ != null)
            {
               _loc5_ = _loc4_[param3];
            }
         }
         if(Boolean(_loc5_))
         {
            _loc6_ = this.translateXMLtoAct(_loc5_);
         }
         if(Boolean(_loc4_) && Boolean(_loc6_))
         {
            _loc6_.m_nameH = -int(_loc4_.nameH);
            _loc6_.xRange = int(_loc4_.xRange);
            _loc6_.yRange = int(_loc4_.yRange);
            _loc6_.waterProof = int(_loc4_.waterproof);
         }
         return _loc6_;
      }
      
      public function translateXMLtoAct(param1:Object) : ActionData
      {
         var _loc3_:int = 0;
         var _loc2_:ActionData = new ActionData();
         _loc2_.m_cName = param1.cName;
         _loc2_.itemName = param1.name;
         _loc2_.m_dIval = StringUtil.extractStringToIntArray(param1.dIval);
         _loc2_.m_fNum = int(param1.fNum);
         if(_loc2_.m_dIval.length == 1)
         {
            _loc3_ = 1;
            while(_loc3_ < _loc2_.m_fNum)
            {
               _loc2_.m_dIval.push(_loc2_.m_dIval[0]);
               _loc3_++;
            }
         }
         _loc2_.m_dStiff = param1.dStiff;
         _loc2_.dJump = param1.dJump;
         _loc2_.m_dSkill = param1.dSkill;
         _loc2_.m_dAttack = param1.dAttack;
         _loc2_.m_dRun = param1.dRun;
         if(param1.wStiff != null)
         {
            _loc2_.m_wStiff = StringUtil.extractStringToIntArray(param1.wStiff);
         }
         if(param1.MSStiff != null)
         {
            _loc2_.m_MSStiff = StringUtil.extractStringToIntArray(param1.MSStiff);
         }
         _loc2_.m_id = int(param1.id);
         _loc2_.m_rid = int(param1.rID);
         _loc2_.m_width = int(param1.witdh);
         _loc2_.m_x = int(param1.x);
         _loc2_.m_y = int(param1.y);
         _loc2_.m_obstacleW = int(param1.blockW);
         _loc2_.m_obstacleH = int(param1.blockH);
         _loc2_.m_isBlock = int(param1.isblock);
         _loc2_.m_scaleX = int(param1.scale_X);
         _loc2_.m_isFlip = int(param1.isflip);
         _loc2_.m_isVertical = int(param1.isVertical);
         _loc2_.m_filterColor = int(param1.filterColor);
         _loc2_.m_startFrame = int(param1.startFrame);
         _loc2_.m_delayEffect = int(param1.delayEffect);
         _loc2_.checkKey = String(param1.checkKey);
         _loc2_.checkAnswer = String(param1.checkAnswer);
         if(_loc2_.m_isVertical == 1)
         {
            _loc2_.m_height = _loc2_.m_width;
         }
         if(Boolean(param1.clearBuffId))
         {
            _loc2_.clearBuffId = int(param1.clearBuffId);
         }
         if(Boolean(param1.noInterrupt))
         {
            _loc2_.noInterrupt = int(param1.noInterrupt) == 1;
         }
         if(Boolean(param1.changeModel))
         {
            _loc2_.changeAction = int(param1.changeModel);
         }
         return _loc2_;
      }
      
      public function getActionData(param1:String, param2:int, param3:int) : ActionData
      {
         var _loc4_:Object = null;
         var _loc5_:ActionData = null;
         if(param3 == 0)
         {
            return null;
         }
         var _loc6_:String = param1 + ":" + param2 + ":" + param3;
         if(this.m_actionDataDic[_loc6_] == null)
         {
            _loc4_ = Global.g_ResourcesManager.getResXMLObject(param1);
            _loc5_ = this.translateXMLtoActionData(_loc4_,param2,param3);
            if(Boolean(_loc5_))
            {
               this.m_actionDataDic[_loc6_] = _loc5_;
            }
         }
         return this.m_actionDataDic[_loc6_];
      }
      
      public function getAllMonsterActionData(param1:String, param2:int, param3:int) : Array
      {
         var _loc4_:Object = null;
         var _loc7_:ActionData = null;
         var _loc9_:Object = null;
         var _loc10_:String = null;
         var _loc5_:Object = null;
         var _loc6_:Array = new Array();
         if(param3 == 0)
         {
            return _loc6_;
         }
         var _loc8_:MonsterInfo = DataMonsterControl.getInstance().getMonInfo(param2);
         if(_loc8_ == null)
         {
            return _loc6_;
         }
         _loc4_ = Global.g_ResourcesManager.getResXMLObject(param1);
         _loc5_ = _loc4_[_loc8_.classId];
         for each(_loc9_ in _loc5_)
         {
            if(!(_loc9_ is String))
            {
               if(int(_loc9_.id) != param3)
               {
                  _loc10_ = param1 + ":" + _loc8_.classId + ":" + _loc9_.id;
                  if(this.m_actionDataDic[_loc10_] == null)
                  {
                     this.m_actionDataDic[_loc10_] = this.translateXMLtoAct(_loc9_);
                     this.m_actionDataDic[_loc10_].m_nameH = -int(_loc5_.nameH);
                     this.m_actionDataDic[_loc10_].xRange = int(_loc5_.yRange);
                     this.m_actionDataDic[_loc10_].yRange = int(_loc5_.yRange);
                  }
                  _loc6_.push(this.m_actionDataDic[_loc10_]);
               }
            }
         }
         return _loc6_;
      }
      
      public function getMonsterActionData(param1:String, param2:int, param3:int) : ActionData
      {
         var _loc4_:Object = null;
         var _loc6_:ActionData = null;
         var _loc5_:int = param3;
         var _loc7_:String = "";
         if(this.checkCanUnrealAction(param2))
         {
            if(param3 == RoleBaseStateCFG.RUN || param3 == RoleBaseStateCFG.WALK)
            {
               _loc5_ = RoleBaseStateCFG.STAND;
               _loc7_ = "waterrun";
            }
         }
         if(param3 == 0)
         {
            return null;
         }
         var _loc8_:MonsterInfo = DataMonsterControl.getInstance().getMonInfo(param2);
         if(_loc8_ == null)
         {
            return null;
         }
         var _loc9_:String = param1 + ":" + _loc8_.classId + ":" + param3 + ":" + _loc7_;
         if(this.m_actionDataDic[_loc9_] == null)
         {
            _loc4_ = Global.g_ResourcesManager.getResXMLObject(param1);
            _loc6_ = this.translateXMLtoActionData(_loc4_,_loc8_.classId,_loc5_);
            if(Boolean(_loc6_))
            {
               if(this.checkCanUnrealAction(param2) && param3 == RoleBaseStateCFG.RUN)
               {
                  _loc6_.m_id = RoleBaseStateCFG.RUN;
                  _loc6_.m_rid = RoleBaseStateCFG.RUN;
               }
               if(this.checkCanUnrealAction(param2) && param3 == RoleBaseStateCFG.WALK)
               {
                  _loc6_.m_id = RoleBaseStateCFG.WALK;
                  _loc6_.m_rid = RoleBaseStateCFG.WALK;
               }
               this.m_actionDataDic[_loc9_] = _loc6_;
            }
         }
         return this.m_actionDataDic[_loc9_];
      }
      
      public function getAllPlayerActionData(param1:String, param2:int, param3:int, param4:int) : Array
      {
         var _loc9_:Object = null;
         var _loc10_:String = null;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         var _loc7_:Object = null;
         var _loc8_:Array = [];
         if(param4 == 0)
         {
            return _loc8_;
         }
         _loc5_ = Global.g_ResourcesManager.getResXMLObject(param1);
         _loc6_ = _loc5_[param2];
         if(_loc6_ == null)
         {
            param2 = 1;
            _loc6_ = _loc5_[param2];
         }
         _loc7_ = _loc6_[param3];
         for each(_loc9_ in _loc7_)
         {
            if(!(_loc9_ is String))
            {
               if(int(_loc9_.id) != param4)
               {
                  _loc10_ = param1 + ":" + param2 + ":" + _loc9_.id + ":" + param3;
                  if(this.m_actionDataDic[_loc10_] == null)
                  {
                     this.m_actionDataDic[_loc10_] = this.translateXMLtoAct(_loc9_);
                     this.m_actionDataDic[_loc10_].m_nameH = -int(_loc6_.nameH);
                  }
                  _loc8_.push(this.m_actionDataDic[_loc10_]);
               }
            }
         }
         return _loc8_;
      }
      
      public function getPlayerActionData(param1:String, param2:int, param3:int, param4:int) : ActionData
      {
         var _loc6_:ActionData = null;
         var _loc5_:int = param4;
         var _loc7_:String = "";
         if(this.checkCanUnrealAction(param2))
         {
            if(param4 == RoleBaseStateCFG.RUN || param4 == RoleBaseStateCFG.TURN || param4 == RoleBaseStateCFG.TURN_RUN || param4 == RoleBaseStateCFG.READY_RUN)
            {
               _loc5_ = RoleBaseStateCFG.STAND;
               _loc7_ = "waterrun";
            }
         }
         var _loc8_:Object = null;
         var _loc9_:Object = null;
         var _loc10_:Object = null;
         var _loc11_:Object = null;
         if(_loc5_ == 0)
         {
            return null;
         }
         var _loc12_:* = param1 + ":" + param2 + ":" + param4 + ":" + param3 + _loc7_;
         if(this.m_actionDataDic[_loc12_] == null)
         {
            _loc8_ = Global.g_ResourcesManager.getResXMLObject(param1);
            _loc9_ = _loc8_[param2];
            if(_loc9_ == null)
            {
               param2 = 1;
               _loc9_ = _loc8_[param2];
            }
            if(_loc9_ == null)
            {
               return null;
            }
            _loc10_ = _loc9_[param3];
            if(_loc10_ == null)
            {
               return null;
            }
            _loc11_ = _loc10_[_loc5_];
            if(_loc11_ == null && param3 != 0)
            {
               _loc10_ = _loc9_[0];
               if(Boolean(_loc10_))
               {
                  _loc11_ = _loc10_[_loc5_];
               }
            }
            if(_loc11_ == null)
            {
               this.m_actionDataDic[_loc12_] = null;
            }
            else
            {
               _loc6_ = this.translateXMLtoAct(_loc11_);
               _loc6_.m_suitId = int(_loc10_.id);
               if(this.checkCanUnrealAction(param2) && (param4 == RoleBaseStateCFG.RUN || param4 == RoleBaseStateCFG.TURN || param4 == RoleBaseStateCFG.TURN_RUN || param4 == RoleBaseStateCFG.READY_RUN))
               {
                  _loc6_.m_id = RoleBaseStateCFG.RUN;
                  _loc6_.m_rid = RoleBaseStateCFG.RUN;
               }
               this.m_actionDataDic[_loc12_] = _loc6_;
               this.m_actionDataDic[_loc12_].m_nameH = -int(_loc9_.nameH);
            }
         }
         return this.m_actionDataDic[_loc12_];
      }
      
      private function checkCanUnrealAction(param1:int) : Boolean
      {
         return staticCFG.checkInWater() && param1 > 1010;
      }
      
      public function getNpcTaskIconActionData(param1:int) : ActionData
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:ActionData = null;
         var _loc5_:int = param1;
         if(this.m_npcActionDataDic[_loc5_] == null)
         {
            _loc2_ = Global.g_ResourcesManager.getResXMLObject("task_icon");
            _loc3_ = _loc2_[_loc5_];
            if(_loc3_ == null)
            {
               return null;
            }
            _loc4_ = this.translateXMLtoAct(_loc3_);
            this.m_npcActionDataDic[_loc5_] = _loc4_;
         }
         return this.m_npcActionDataDic[_loc5_];
      }
      
      public function getNpcAnimActionData(param1:int) : ActionData
      {
         var _loc5_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:ActionData = null;
         _loc2_ = Global.g_ResourcesManager.getResXMLObject("act_npc");
         _loc3_ = _loc2_[param1];
         _loc4_ = new ActionData();
         _loc4_.m_cName = _loc3_.picName;
         _loc4_.m_dIval = String(_loc3_.dIval).split(",");
         _loc4_.m_fNum = _loc3_.fNum;
         if(_loc4_.m_dIval.length == 1)
         {
            _loc5_ = 1;
            while(_loc5_ < _loc4_.m_fNum)
            {
               _loc4_.m_dIval.push(_loc4_.m_dIval[0]);
               _loc5_ += 1;
            }
         }
         _loc4_.m_id = param1;
         _loc4_.m_rid = 1;
         _loc4_.m_width = int(_loc3_.witdh);
         _loc4_.m_x = int(_loc3_.offsetX);
         _loc4_.m_y = int(_loc3_.offsetY);
         return _loc4_;
      }
   }
}

