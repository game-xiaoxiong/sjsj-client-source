package control.buff
{
   import control.MessageControl;
   import control.events.DataRoleEvent;
   import control.player.RoleMonsterControl;
   import control.player.RolePlayerControl;
   import data.BuffData;
   import data.GameData;
   import data.HurtData;
   import data.IroleData;
   import data.PlayerData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import render.IRenderItem;
   import utils.ColorTool;
   
   public class AbsBuff extends EventDispatcher implements IBuff
   {
      
      protected static var colorDic:Dictionary = new Dictionary();
      
      protected static var strokeDic:Dictionary = new Dictionary();
      
      protected var m_data:BuffData;
      
      protected var m_complete:Boolean;
      
      protected var m_roleData:IroleData;
      
      protected var m_sender:IroleData;
      
      protected var m_displayRole:IRenderItem;
      
      protected var m_blockHurtAct:Boolean;
      
      protected var m_blockCastSkill:Boolean;
      
      protected var m_blockAction:Boolean;
      
      protected var m_blockKeyMove:Boolean;
      
      protected var m_blockJump:Boolean;
      
      protected var m_blockItem:Boolean;
      
      protected var m_blockKeyInput:Boolean;
      
      protected var m_blockKeyUp:Boolean;
      
      protected var m_blockClickAutoWalk:Boolean;
      
      protected var m_damageDelay:Boolean;
      
      protected var m_pauseSkill:Boolean;
      
      protected var m_addTimeIndex:int;
      
      protected var m_lastActID:int;
      
      protected var m_noTime:Boolean;
      
      protected var m_blockDir:BuffDirection;
      
      protected var m_completeByCheck:Boolean;
      
      public function AbsBuff(param1:BuffData)
      {
         super();
         m_data = param1;
         m_noTime = false;
         if(m_data && m_data.time == -1000)
         {
            m_noTime = true;
         }
         initDatas();
      }
      
      protected function initDatas() : void
      {
         if(m_data == null)
         {
            return;
         }
         if(m_data.effectRoleID > 0)
         {
            m_roleData = GameData.g_playerList.getPlayer(m_data.effectRoleID);
         }
         else
         {
            m_roleData = GameData.g_monsterList.getMonster(m_data.effectRoleID);
         }
         if(m_data.senderId > 0)
         {
            m_sender = GameData.g_playerList.getPlayer(m_data.senderId);
         }
         else
         {
            m_sender = null;
         }
         if(m_data.effectRoleID > 0)
         {
            m_displayRole = RolePlayerControl.getInstance().getPlayer(m_data.effectRoleID);
         }
         else
         {
            m_displayRole = RoleMonsterControl.getInstance().getMonster(m_data.effectRoleID);
         }
         if(colorDic[m_roleData.id] == null)
         {
            colorDic[m_roleData.id] = [];
         }
         if(strokeDic[m_roleData.id] == null)
         {
            strokeDic[m_roleData.id] = [];
         }
         if(m_displayRole == null)
         {
         }
         m_damageDelay = false;
      }
      
      public function resetBuffEffects() : void
      {
         if(!m_data)
         {
            return;
         }
         initDatas();
         setEffectAction();
         setColor();
         setStroke();
      }
      
      protected function setEffectAction() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PlayerData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         _loc3_ = 0;
         if(m_data.effectact > 0 || m_data.skinEffectId && m_data.skinEffectId.length > 0 && m_data.skinEffectId[0][0] > 0)
         {
            if(m_displayRole)
            {
               _loc2_ = int(m_data.effectact);
               if(m_sender)
               {
                  _loc1_ = GameData.g_playerList.getPlayer(m_sender.id);
                  if(_loc1_ && _loc1_.skinItem > 0)
                  {
                     _loc3_ = int(m_data.getSkinEffectId(_loc1_.skinItem));
                     if(_loc3_ > 0)
                     {
                        _loc2_ = _loc3_;
                     }
                  }
                  else if(m_data.skinId > 0)
                  {
                     _loc3_ = int(m_data.getSkinEffectId(m_data.skinId));
                     if(_loc3_ > 0)
                     {
                        _loc2_ = _loc3_;
                     }
                  }
               }
               else if(m_data.skinId > 0)
               {
                  _loc3_ = int(m_data.getSkinEffectId(m_data.skinId));
                  if(_loc3_ > 0)
                  {
                     _loc2_ = _loc3_;
                  }
               }
               if(m_data.objNameTop > 0)
               {
                  m_displayRole.addEffect(_loc2_,m_data.id,m_data.layout,"ACT_buff",55);
               }
               else
               {
                  trace("------------------------ buff的皮肤特效id:" + _loc2_ + "武魂皮肤id:" + m_data.skinId);
                  if(_loc2_ == 10460201 && m_data.skinId == 1004601)
                  {
                     _loc2_ = 10460200;
                  }
                  m_displayRole.addEffect(_loc2_,m_data.id,m_data.layout);
               }
            }
         }
      }
      
      protected function setColor() : void
      {
         if(m_displayRole)
         {
            if(m_data.color != 0)
            {
               m_roleData.currentColorBuffID = m_data.id;
               colorDic[m_roleData.id].push(m_data.color);
               ColorTool.addOverAllColor(m_data.color,m_displayRole.self);
            }
         }
      }
      
      protected function setStroke() : void
      {
         if(m_displayRole)
         {
            if(m_data.stroke != 0)
            {
               m_roleData.currentStrokeBuffID = m_data.id;
               strokeDic[m_roleData.id].push(m_data.stroke);
               ColorTool.removeStroke(m_data.stroke - 1,m_displayRole.self);
               ColorTool.addStroke(m_data.stroke - 1,m_displayRole.self);
            }
         }
      }
      
      public function get data() : BuffData
      {
         return m_data;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(m_complete)
         {
            return;
         }
         if(m_noTime)
         {
            return;
         }
         m_data.time -= param1;
         if(m_data.time <= 0)
         {
            m_complete = true;
            onComplete();
            dispatchEvent(new Event("complete"));
            return;
         }
         if(m_data.check != null && m_roleData)
         {
            switch(m_data.check[1])
            {
               case 3:
                  _loc3_ = int(m_roleData.HP);
                  break;
               case 4:
                  _loc3_ = int(m_roleData.MP);
            }
            switch(m_data.check[2])
            {
               case 100:
                  _loc2_ = m_roleData.maxHP * m_data.check[3];
                  break;
               case 101:
                  _loc2_ = m_roleData.maxMP * m_data.check[3];
            }
            if(m_data.check[0] == 0 && _loc3_ == _loc2_)
            {
               return;
            }
            if(m_data.check[0] == -1 && _loc3_ < _loc2_)
            {
               return;
            }
            if(m_data.check[0] == 1 && _loc3_ > _loc2_)
            {
               return;
            }
            m_completeByCheck = true;
            m_complete = true;
            onComplete();
            dispatchEvent(new Event("complete"));
         }
      }
      
      protected function onComplete() : void
      {
      }
      
      public function destroy() : void
      {
         if(m_data && !(this is IClientBuff))
         {
            trace("buff清除时，剩余时间m_data.time:",m_data.time);
         }
         if(m_roleData)
         {
            m_roleData.removeEventListener(DataRoleEvent.CHANGE_ACTION,onActChange);
         }
         if(colorDic[m_roleData.id])
         {
            colorDic[m_roleData.id] = null;
            delete colorDic[m_roleData.id];
         }
         if(strokeDic[m_roleData.id])
         {
            strokeDic[m_roleData.id] = null;
            delete strokeDic[m_roleData.id];
         }
         if(m_displayRole)
         {
            m_displayRole.removeEffect(m_data.id);
            if(m_roleData.currentStrokeBuffID == m_data.id)
            {
               ColorTool.removeStroke(m_data.stroke,m_displayRole.self);
            }
            if(m_roleData.currentColorBuffID == m_data.id)
            {
               ColorTool.removeColor(m_data.color,m_displayRole.self);
            }
         }
         m_data = null;
         m_roleData = null;
         m_displayRole = null;
      }
      
      protected function stopRole() : void
      {
         if(m_roleData.curSkillID != 0)
         {
            return;
         }
         m_roleData.dir = 0;
         if(m_roleData.actID == 3 || m_roleData.actID == 2 || m_roleData.actID == 37 || m_roleData.actID == 34 || m_roleData.actID == 32)
         {
            m_roleData.actID = 1;
         }
         if(m_roleData.id == GameData.g_id)
         {
            m_roleData.addEventListener(DataRoleEvent.CHANGE_ACTION,onActChange);
         }
      }
      
      private function onActChange(param1:Event) : void
      {
         if(m_lastActID == 12 && (m_roleData.actID == 1 || m_roleData.actID == 33 || m_roleData.actID == 38 || m_roleData.actID == 50))
         {
            MessageControl.getInstance().sendMeMoveCMD();
         }
         else if(m_roleData.actID == 2 || m_roleData.actID == 3 || m_roleData.actID == 37 || m_roleData.actID == 34)
         {
            m_roleData.actID = 1;
            m_roleData.dir = 0;
         }
         m_lastActID = m_roleData.actID;
      }
      
      public function disperse() : void
      {
      }
      
      public function get addTimeIndex() : int
      {
         return m_addTimeIndex;
      }
      
      public function set addTimeIndex(param1:int) : void
      {
         m_addTimeIndex = param1;
      }
      
      public function get id() : Object
      {
         if(m_data.group == 21210401)
         {
            return m_data.id;
         }
         return m_data.group;
      }
      
      public function get clearBuffArr() : Array
      {
         if(m_data)
         {
            return m_data.groupArr;
         }
         return [this.id];
      }
      
      public function onCastSkill(param1:int) : void
      {
      }
      
      public function blockHurtAct(param1:HurtData) : Boolean
      {
         return m_blockHurtAct;
      }
      
      public function blockCastSkill(param1:int) : Boolean
      {
         return m_blockCastSkill;
      }
      
      public function blockAction(param1:int) : Boolean
      {
         return m_blockAction;
      }
      
      public function blockKeyMove(param1:int) : Boolean
      {
         return m_blockKeyMove;
      }
      
      public function blockJump() : Boolean
      {
         return m_blockJump;
      }
      
      public function blockKeyDown(param1:int) : Boolean
      {
         return m_blockKeyInput;
      }
      
      public function blockKeyUp(param1:int) : Boolean
      {
         return m_blockKeyUp;
      }
      
      public function blockClickAutoWalk() : Boolean
      {
         return m_blockClickAutoWalk;
      }
      
      public function damageDelay() : Boolean
      {
         return m_damageDelay;
      }
      
      public function pauseSkill() : Boolean
      {
         return m_pauseSkill;
      }
      
      public function blockDir() : BuffDirection
      {
         return m_blockDir;
      }
      
      public function get complete() : Boolean
      {
         return m_complete;
      }
      
      public function resetBuffAlpha() : Number
      {
         return 1;
      }
      
      public function resetBuffScale() : Point
      {
         return null;
      }
      
      public function resetBuffFilter() : void
      {
      }
      
      public function lockHPAdd() : Point
      {
         return new Point(1,0);
      }
      
      public function lockHPMinus() : Point
      {
         return new Point(1,0);
      }
      
      public function lockMPAdd() : Point
      {
         return new Point(1,0);
      }
      
      public function lockMPMinus() : Point
      {
         return new Point(1,0);
      }
      
      public function get hurtEffectAct() : int
      {
         if(m_data)
         {
            return m_data.hurtEffectAct;
         }
         return 0;
      }
   }
}

