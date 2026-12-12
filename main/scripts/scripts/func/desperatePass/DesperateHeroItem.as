package func.desperatePass
{
   import control.data.DataBackpackControl;
   import control.room.RoomControl;
   import control.room.RoomPlayerItemData;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.chaosDemo.ChaosDemoControl;
   import newFunc.qiHunPass.QiHunPassControl;
   
   public class DesperateHeroItem
   {
      
      private var m_content:MovieClip;
      
      private var m_mcMask:AvatarItem;
      
      private var m_mcSelected:AvatarItem;
      
      private var m_mcLock:MovieClip;
      
      private var m_mcType:MovieClip;
      
      private var m_mcNohave:MovieClip;
      
      private var m_mcLv:MovieClip;
      
      private var m_txtLv:TextField;
      
      private var m_mcSomeBodySelect:MovieClip;
      
      private var m_index:int;
      
      private var m_type:int;
      
      private var m_soulId:int;
      
      private var m_data:Object;
      
      private var m_soulList:Array;
      
      public function DesperateHeroItem(param1:MovieClip, param2:int, param3:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_type = param3;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcMask = new AvatarItem(m_content["fla_mcAvatar"] as MovieClip);
         m_mcSelected = new AvatarItem(m_content["fla_mcAvatarSelected"] as MovieClip);
         m_mcSelected.visible = false;
         m_mcLock = m_content["fla_mcLock"];
         m_mcLock.visible = false;
         m_mcType = m_content["fla_mcType"];
         m_mcType.gotoAndStop(1);
         m_mcType.visible = false;
         m_mcNohave = m_content["fla_mcNoHave"];
         m_mcNohave.visible = false;
         m_mcLv = m_content["fla_mcLv"];
         m_mcLv.visible = false;
         m_txtLv = m_mcLv["fla_txtlv"];
         m_txtLv.text = "Lv.100";
         m_mcSomeBodySelect = m_content["fla_mcSomeBodySelect"];
         m_mcSomeBodySelect.visible = false;
         m_mcSomeBodySelect.mouseEnabled = false;
      }
      
      public function setDate() : void
      {
         if(!m_content)
         {
            return;
         }
         this.update();
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:RoomPlayerItemData = null;
         var _loc4_:int = 0;
         _loc3_ = null;
         var _loc6_:int = 0;
         _loc3_ = null;
         _loc6_ = 0;
         m_mcSomeBodySelect.visible = false;
         if(m_type == 1 || m_type == 2)
         {
            m_data = DesperatePassControl.getInstance().getSoulDataById(m_index);
            m_soulId = int(m_data["SoulId"]);
            _loc2_ = DataBackpackControl.getInstance().getHaveSoulNum(m_soulId,3,100);
            m_mcMask.setSoulData(m_soulId,_loc2_);
            m_mcSelected.visible = false;
            m_mcType.visible = true;
            m_mcType.gotoAndStop(int(m_data["SoulType"]));
            m_mcLock.visible = false;
            m_mcNohave.visible = _loc2_ <= 0 && m_type == 1;
            m_mcLock.visible = _loc2_ <= 0 && m_type == 2;
            m_mcLv.visible = _loc2_ > 0 && m_type == 1;
            if(_loc2_ > 0 && m_type == 2)
            {
               m_mcSelected.setSoulData(m_soulId,_loc2_);
               m_mcSelected.visible = DesperatePassControl.getInstance().m_currentSelectSoulId == m_soulId;
               _loc1_ = DesperatePassControl.getInstance().m_soulList;
               if(_loc1_.length > 0)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _loc1_.length)
                  {
                     if(_loc1_[_loc5_][0] != GameData.me.id && _loc1_[_loc5_][1] == m_soulId)
                     {
                        m_mcSomeBodySelect.visible = true;
                     }
                     _loc5_++;
                  }
               }
            }
         }
         if(m_type == 3)
         {
            m_mcMask.setSoulData(0,0);
            _loc3_ = RoomControl.getInstance().stateData.getRoomPlayerByIndex(this.m_index);
            m_soulList = DesperatePassControl.getInstance().m_soulList;
            if(m_soulList.length > 0 && _loc3_ != null)
            {
               _loc4_ = 0;
               while(_loc4_ < m_soulList.length)
               {
                  if(m_soulList[_loc4_][0] == _loc3_.playerData.id)
                  {
                     m_mcMask.setSoulData(m_soulList[_loc4_][1],1);
                  }
                  _loc4_++;
               }
            }
            m_mcSelected.visible = false;
         }
         if(m_type == 5)
         {
            m_mcMask.setSoulData(0,0);
            _loc3_ = RoomControl.getInstance().stateData.getRoomPlayerByIndex(this.m_index);
            if(_loc3_ != null)
            {
               _loc6_ = int(_loc3_.playerData.soulID);
               ChaosDemoControl.getInstance().setPlayerSoulIdByUid(_loc3_.playerData.id,_loc6_);
               m_mcMask.setSoulData(_loc6_,1);
            }
         }
         if(m_type == 7)
         {
            m_mcMask.setSoulData(0,0);
            _loc3_ = RoomControl.getInstance().stateData.getRoomPlayerByIndex(this.m_index);
            if(_loc3_ != null)
            {
               _loc6_ = int(_loc3_.playerData.soulID);
               QiHunPassControl.getInstance().setPlayerSoulIdByUid(_loc3_.playerData.id,_loc6_);
               m_mcMask.setSoulData(_loc6_,1);
            }
         }
      }
      
      public function updateEnd(param1:int) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         var _loc4_:int = 0;
         var _loc2_:RoomPlayerItemData = null;
         m_mcSomeBodySelect.visible = false;
         if(m_type == 4)
         {
            m_mcMask.setSoulData(0,0);
            m_soulList = DesperatePassControl.getInstance().m_soulList;
            if(m_soulList.length > 0)
            {
               _loc3_ = 0;
               while(_loc3_ < m_soulList.length)
               {
                  if(m_soulList[_loc3_][0] == param1)
                  {
                     m_mcMask.setSoulData(m_soulList[_loc3_][1],1);
                  }
                  _loc3_++;
               }
            }
            m_mcSelected.visible = false;
         }
         if(m_type == 6)
         {
            m_mcMask.setSoulData(0,0);
            m_soulList = ChaosDemoControl.getInstance().m_resultPlayerInfo;
            if(m_soulList.length > 0)
            {
               _loc3_ = 0;
               while(_loc3_ < m_soulList.length)
               {
                  if(m_soulList[_loc3_][0] == param1)
                  {
                     _loc4_ = ChaosDemoControl.getInstance().getPlayerSoulIdByUid(param1);
                     if(_loc4_ == 0)
                     {
                        _loc2_ = RoomControl.getInstance().stateData.getRoomPlayerById(param1);
                        if(_loc2_ != null && _loc2_.playerData != null)
                        {
                           _loc4_ = int(_loc2_.playerData.soulID);
                        }
                     }
                     m_mcMask.setSoulData(_loc4_,1);
                     break;
                  }
                  _loc3_++;
               }
            }
            m_mcSelected.visible = false;
         }
      }
   }
}

