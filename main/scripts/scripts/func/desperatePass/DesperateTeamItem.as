package func.desperatePass
{
   import control.room.RoomControl;
   import control.room.RoomPlayerItemData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import func.chaosDemo.ChaosDemoControl;
   import newFunc.qiHunPass.QiHunPassControl;
   import newFunc.teamHall.RoomMemberItem;
   
   public class DesperateTeamItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_type:int;
      
      private var m_mcBasicInfo:RoomMemberItem;
      
      private var m_mcHeroAvatar:DesperateHeroItem;
      
      private var m_btnAddFriend:SimpleButton;
      
      private var m_mcEndResult:MovieClip;
      
      private var m_txtKillCount:TextField;
      
      private var m_txtDMGPercentage:TextField;
      
      private var m_txtChallengeCount:TextField;
      
      private var m_mcTitle:MovieClip;
      
      private var m_mcTitle1:MovieClip;
      
      private var m_mcReady:MovieClip;
      
      private var m_mcLock:MovieClip;
      
      private var m_soulList:Array;
      
      public function DesperateTeamItem(param1:MovieClip, param2:int, param3:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_type = param3;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcBasicInfo = new RoomMemberItem(m_content["fla_mcBasicInfo"] as MovieClip,m_index,0);
         m_mcHeroAvatar = new DesperateHeroItem(m_content["fla_mcHero"],m_index,m_type);
         m_txtChallengeCount = m_content["fla_txtChallengeCount"];
         m_btnAddFriend = m_content["fla_btnFriend"];
         m_btnAddFriend.visible = false;
         m_mcEndResult = m_content["fla_mcEndResult"];
         m_mcEndResult.visible = false;
         m_txtKillCount = m_mcEndResult["fla_txtKillCount"];
         m_txtDMGPercentage = m_mcEndResult["fla_txtDMGPercentage"];
         m_mcReady = m_content["fla_mcReady"];
         m_mcTitle = m_mcEndResult["fla_mcTitle"];
         m_mcTitle.gotoAndStop(1);
         m_mcTitle1 = m_mcEndResult["fla_mcTitle1"];
         m_mcTitle1.gotoAndStop(1);
         if(m_type == 7)
         {
            m_mcLock = m_content["fla_mcLock"];
            m_mcLock.visible = false;
         }
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         _loc2_ = 0;
         var _loc3_:int = 0;
         m_mcBasicInfo.refresh();
         m_mcHeroAvatar.setDate();
         m_txtChallengeCount.text = "挑战次数: 0/0";
         m_txtChallengeCount.visible = false;
         m_mcReady.visible = false;
         m_mcEndResult.visible = false;
         var _loc1_:RoomPlayerItemData = RoomControl.getInstance().stateData.getRoomPlayerByIndex(this.m_index);
         if(m_type < 5)
         {
            m_soulList = DesperatePassControl.getInstance().m_soulList;
            if(m_soulList.length > 0 && _loc1_ != null)
            {
               _loc2_ = 0;
               while(_loc2_ < m_soulList.length)
               {
                  if(m_soulList[_loc2_][0] == _loc1_.playerData.id)
                  {
                     m_txtChallengeCount.text = "挑战次数: " + (int(2 - m_soulList[_loc2_][2])) + "/2";
                     m_mcReady.visible = m_type == 3 && m_soulList[_loc2_][1] != 0;
                     m_txtChallengeCount.visible = true;
                  }
                  _loc2_++;
               }
            }
         }
         else if(m_type == 7)
         {
            m_mcLock.visible = false;
            m_soulList = QiHunPassControl.getInstance().m_playerList;
            if(m_soulList.length > 0 && _loc1_ != null)
            {
               _loc2_ = 0;
               while(_loc2_ < m_soulList.length)
               {
                  if(m_soulList[_loc2_][0] == _loc1_.playerData.id)
                  {
                     m_txtChallengeCount.text = "挑战次数: " + m_soulList[_loc2_][1] + "/3";
                     m_txtChallengeCount.visible = true;
                     if(m_type == 7)
                     {
                        m_mcLock.visible = !m_soulList[_loc2_][2];
                        m_mcReady.visible = m_type == 7 && _loc1_.state && m_soulList[_loc2_][2];
                     }
                     else
                     {
                        m_mcReady.visible = m_type == 5 && _loc1_.state;
                     }
                  }
                  _loc2_++;
               }
            }
         }
         else
         {
            m_soulList = ChaosDemoControl.getInstance().m_playerList;
            if(m_soulList.length > 0 && _loc1_ != null)
            {
               _loc2_ = 0;
               while(_loc2_ < m_soulList.length)
               {
                  if(m_soulList[_loc2_][0] == _loc1_.playerData.id)
                  {
                     _loc3_ = m_type == 5 ? 3 : 5;
                     m_txtChallengeCount.text = "挑战次数: " + (int(_loc3_ - m_soulList[_loc2_][1])) + "/" + _loc3_;
                     m_txtChallengeCount.visible = true;
                     if(m_type == 7)
                     {
                        m_mcLock.visible = !m_soulList[_loc2_][2];
                        m_mcReady.visible = m_type == 7 && _loc1_.state && m_soulList[_loc2_][2];
                     }
                     else
                     {
                        m_mcReady.visible = m_type == 5 && _loc1_.state;
                     }
                  }
                  _loc2_++;
               }
            }
         }
         m_mcBasicInfo.seteCharacterBgVisble(false);
      }
      
      public function updateEnd(param1:Array, param2:*, param3:*) : void
      {
         m_mcTitle.gotoAndStop(1);
         m_mcTitle1.gotoAndStop(1);
         m_mcTitle.x = 36;
         m_mcTitle1.x = 36;
         m_mcReady.visible = false;
         m_mcEndResult.visible = true;
         m_txtDMGPercentage.visible = m_type != 6;
         m_txtChallengeCount.visible = false;
         if(param1 != null)
         {
            if(m_type != 6)
            {
               m_txtKillCount.text = param1[3];
               m_txtDMGPercentage.text = param1[2] + "%";
               m_mcBasicInfo.refreshDesperatePassEnd(param1[0]);
               m_mcHeroAvatar.updateEnd(param1[0]);
               if(param2 == param1[0])
               {
                  m_mcTitle.gotoAndStop(3);
               }
               if(param3 == param1[0])
               {
                  m_mcTitle.gotoAndStop(2);
               }
               if(param2 == param3 && param3 == param1[0])
               {
                  m_mcTitle.gotoAndStop(2);
                  m_mcTitle1.gotoAndStop(3);
                  m_mcTitle.x = -16;
                  m_mcTitle1.x = 76;
               }
            }
            else
            {
               m_txtKillCount.text = ChaosDemoControl.getInstance().formatWanStr(String(param1[1]));
               m_mcBasicInfo.refreshDesperatePassEnd(param1[0]);
               m_mcHeroAvatar.updateEnd(param1[0]);
            }
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
         m_mcBasicInfo.seteCharacterBgVisble(false);
         m_mcBasicInfo.setBtnOpenVisble(false);
      }
      
      public function setPosition(param1:int) : void
      {
         m_content.x = param1;
      }
   }
}

