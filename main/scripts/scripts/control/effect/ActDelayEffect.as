package control.effect
{
   import cfg.Global;
   import control.ObjectManager;
   import data.IroleData;
   import flash.display.DisplayObject;
   import render.effect.actDelay.DelayEffectData;
   import render.role.MonsterDelay;
   import render.role.Player4Buffer;
   import utils.DisplayTool;
   
   public class ActDelayEffect
   {
      
      private var m_roleID:int;
      
      private var m_actID:int;
      
      private var m_dataArr:Array;
      
      private var m_monArr:Array;
      
      private var m_delayFrame:int;
      
      private var m_num:int;
      
      private var m_maxLength:int;
      
      private var m_effectData:DelayEffectData;
      
      private var m_colorFilter:Array;
      
      private var m_isPlayer:Boolean;
      
      public function ActDelayEffect(param1:int, param2:int, param3:int)
      {
         super();
         this.m_roleID = param1;
         this.m_actID = param2;
         this.m_effectData = this.getEffectData(param3);
         if(this.m_roleID > 0)
         {
            this.m_isPlayer = true;
         }
         else
         {
            this.m_isPlayer = false;
         }
         if(this.m_effectData == null)
         {
            this.clear();
            return;
         }
         this.init();
      }
      
      private function init() : void
      {
         var _loc1_:int = 0;
         var _loc2_:DisplayObject = null;
         var _loc3_:Number = NaN;
         this.m_delayFrame = this.m_effectData.delayFrame;
         this.m_num = this.m_effectData.num;
         this.m_maxLength = this.m_delayFrame * (this.m_num + 1);
         this.m_dataArr = [];
         this.m_monArr = [];
         this.m_colorFilter = this.m_effectData.getFilter();
         _loc1_ = 0;
         while(_loc1_ < this.m_num)
         {
            if(this.m_isPlayer)
            {
               _loc2_ = ObjectManager.getInstance().getPlayerDelay();
            }
            else
            {
               _loc2_ = ObjectManager.getInstance().getMonsterDelay();
            }
            _loc3_ = this.m_effectData.firAlpha - _loc1_ * this.m_effectData.minusAlpha;
            if(_loc3_ < 0)
            {
               _loc3_ = 0;
            }
            _loc2_.visible = false;
            _loc2_.alpha = _loc3_;
            _loc2_.filters = this.m_colorFilter;
            Global.g_SceneManager.addChildToScene(_loc2_,2);
            this.m_monArr.push(_loc2_);
            _loc1_++;
         }
      }
      
      private function getEffectData(param1:int) : DelayEffectData
      {
         var _loc3_:XML = Global.g_ResourcesManager.getResXML("ACT_delay");
         var _loc4_:XML = _loc3_.item.(@id == param1)[0];
         var _loc2_:DelayEffectData = null;
         if(_loc4_)
         {
            _loc2_ = new DelayEffectData();
            _loc2_.num = int(_loc4_.@Num);
            _loc2_.delayFrame = int(_loc4_.@DelayFrame);
            _loc2_.firAlpha = Number(_loc4_.@FirAlpha);
            _loc2_.minusAlpha = Number(_loc4_.@MinusAlpha);
            _loc2_.colorR = int(_loc4_.@ColorR);
            _loc2_.colorG = int(_loc4_.@ColorG);
            _loc2_.colorB = int(_loc4_.@ColorB);
            _loc2_.filterType = int(_loc4_.@FilterType);
         }
         return _loc2_;
      }
      
      public function set actID(param1:int) : void
      {
         this.m_actID = param1;
      }
      
      public function addRoleData(param1:IroleData) : void
      {
         var _loc2_:IroleData = null;
         if(param1 == null)
         {
            return;
         }
         if(!this.m_dataArr)
         {
            this.clear();
            return;
         }
         if(param1.actID == m_actID)
         {
            if(this.m_dataArr.length < this.m_maxLength)
            {
               if(this.m_isPlayer)
               {
                  _loc2_ = ObjectManager.getInstance().getPlayerData();
               }
               else
               {
                  _loc2_ = ObjectManager.getInstance().getMonDataDelay();
               }
            }
            else
            {
               _loc2_ = this.m_dataArr.pop();
            }
            _loc2_.h = param1.h;
            _loc2_.x = param1.x;
            _loc2_.y = param1.y;
            _loc2_.actID = param1.actID;
            _loc2_.dir = param1.dir;
            _loc2_.panelDir = param1.panelDir;
            _loc2_.id = param1.id;
            _loc2_.classID = param1.classID;
            _loc2_.suitBodyId = param1.suitBodyId;
            this.m_dataArr.unshift(_loc2_);
         }
         else
         {
            this.clear();
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Object = null;
         var _loc2_:IroleData = null;
         if(!this.m_monArr)
         {
            return;
         }
         var _loc3_:int = this.m_delayFrame;
         _loc4_ = 0;
         while(_loc4_ < this.m_monArr.length)
         {
            _loc5_ = this.m_monArr[_loc4_];
            if(this.m_dataArr.length > _loc3_)
            {
               _loc2_ = this.m_dataArr[_loc3_];
               _loc5_.reset(_loc2_);
               _loc5_.refresh(param1);
               _loc5_.visible = true;
            }
            else
            {
               _loc5_.visible = false;
            }
            _loc3_ += this.m_delayFrame;
            _loc4_++;
         }
      }
      
      public function clear() : void
      {
         ActDeclayContol.getInstance().deleMonsterEff(this.m_roleID,this.m_actID);
         if(!this.m_monArr)
         {
            return;
         }
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.m_monArr.length)
         {
            DisplayTool.removeFromStage(this.m_monArr[_loc1_]);
            if(this.m_isPlayer)
            {
               (this.m_monArr[_loc1_] as Player4Buffer).clear();
               ObjectManager.getInstance().recyclePlayerDelay(this.m_monArr[_loc1_] as Player4Buffer);
            }
            else
            {
               (this.m_monArr[_loc1_] as MonsterDelay).clear();
               ObjectManager.getInstance().recycleMonDelay(this.m_monArr[_loc1_] as MonsterDelay);
            }
            _loc1_++;
         }
         m_monArr.length = 0;
         m_monArr = null;
         if(!this.m_dataArr)
         {
            return;
         }
         while(this.m_dataArr.length > 0)
         {
            if(this.m_isPlayer)
            {
               ObjectManager.getInstance().recyclePlayerData(this.m_dataArr.pop());
            }
            else
            {
               ObjectManager.getInstance().recycleMonData(this.m_dataArr.pop());
            }
         }
         m_dataArr.length = 0;
         m_dataArr = null;
      }
   }
}

