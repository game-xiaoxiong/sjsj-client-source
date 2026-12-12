package control.buff.server
{
   import cfg.*;
   import control.*;
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import control.data.*;
   import control.map.*;
   import data.BuffData;
   import data.PlayerData;
   import render.role.Player4Buffer;
   
   public class BuffDamageDelay extends AbsBuff implements IBuff
   {
      
      private var m_player4Buffer:Array;
      
      private var m_playerDataArr:Array;
      
      public function BuffDamageDelay(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         if(!m_roleData)
         {
            return;
         }
         m_playerDataArr = [];
         m_damageDelay = true;
         var _loc5_:int = 0;
         m_player4Buffer = [];
         var _loc1_:Array = null;
         if(m_data && m_data.buff27Color && m_data.buff27Color.length > 0)
         {
            _loc1_ = [];
            i = 0;
            while(i < 20)
            {
               _loc1_.push(m_data.buff27Color[i + 1]);
               i = Number(i) + 1;
            }
         }
         var _loc2_:PlayerData = this.m_roleData as PlayerData;
         var _loc3_:int = int(_loc2_.actID);
         if(_loc2_.actID == 3 || _loc2_.actID == 2)
         {
            if(_loc2_.personalityChangeAction && _loc2_.personalityChangeAction[0] == 1)
            {
               _loc3_ = int(_loc2_.personalityChangeAction[1]);
            }
         }
         var _loc4_:Player4Buffer = null;
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            _loc4_ = new Player4Buffer(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance(),_loc1_);
            _loc4_.alpha = (_loc5_ + 1) * 0.25;
            if(_loc3_ != _loc2_.actID)
            {
               _loc2_ = new PlayerData();
               _loc2_.h = m_roleData.h;
               _loc2_.x = m_roleData.x;
               _loc2_.y = m_roleData.y;
               _loc2_.actID = _loc3_;
               _loc2_.dir = m_roleData.dir;
               _loc2_.panelDir = m_roleData.panelDir;
               _loc2_.id = m_roleData.id;
               _loc2_.classID = m_roleData.classID;
               _loc2_.suitBodyId = m_roleData.suitBodyId;
            }
            m_player4Buffer.push(_loc4_);
            _loc4_.reset(_loc2_);
            if(MapControl.getInstance().mapData)
            {
               _loc4_.resetShadow(MapControl.getInstance().mapData.shadowType);
            }
            Global.g_SceneManager.addChildToScene(_loc4_,2);
            _loc5_++;
         }
      }
      
      override public function refresh(param1:int) : void
      {
         var _loc3_:PlayerData = null;
         var _loc7_:int = 0;
         var _loc2_:Player4Buffer = null;
         var _loc5_:int = 0;
         super.refresh(param1);
         if(!this.m_player4Buffer || this.m_player4Buffer.length < 1)
         {
            return;
         }
         var _loc4_:PlayerData = this.m_roleData as PlayerData;
         var _loc6_:int = 3;
         if(m_data && m_data.buff27Color && m_data.buff27Color.length > 0)
         {
            _loc6_ = int(m_data.buff27Color[0]);
         }
         _loc7_ = (this.m_player4Buffer.length + 1) * _loc6_;
         if(this.m_playerDataArr.length < _loc7_)
         {
            _loc3_ = new PlayerData();
         }
         else
         {
            _loc3_ = this.m_playerDataArr.shift();
         }
         _loc3_.h = m_roleData.h;
         _loc3_.x = m_roleData.x;
         _loc3_.y = m_roleData.y;
         _loc3_.actID = m_roleData.actID;
         _loc3_.dir = m_roleData.dir;
         _loc3_.panelDir = m_roleData.panelDir;
         _loc3_.id = m_roleData.id;
         _loc3_.classID = m_roleData.classID;
         _loc3_.suitBodyId = m_roleData.suitBodyId;
         if(_loc4_.actID == 3 || _loc4_.actID == 2)
         {
            if(_loc4_.personalityChangeAction && _loc4_.personalityChangeAction[0] == 1)
            {
               _loc3_.actID = _loc4_.personalityChangeAction[1];
            }
         }
         this.m_playerDataArr.push(_loc3_);
         var _loc8_:int = this.m_playerDataArr.length - 1;
         _loc5_ = this.m_player4Buffer.length - 1;
         while(_loc5_ >= 0)
         {
            _loc8_ -= _loc6_;
            if(_loc8_ >= 0)
            {
               _loc2_ = this.m_player4Buffer[_loc5_];
               _loc2_.reset(this.m_playerDataArr[_loc8_] as PlayerData);
               _loc2_.refresh(param1);
            }
            _loc5_--;
         }
      }
      
      override public function destroy() : void
      {
         var _loc1_:Player4Buffer = null;
         for each(_loc1_ in m_player4Buffer)
         {
            _loc1_.destroy();
         }
         m_playerDataArr.length = 0;
         m_playerDataArr = null;
         m_player4Buffer.length = 0;
         m_player4Buffer = null;
         super.destroy();
      }
   }
}

