package newFunc.qiHunPass
{
   import control.room.RoomControl;
   import control.room.RoomPlayerItemData;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.desperatePass.DesperateTeamItem;
   import newFunc.qiHunPass.data.QiHunPassSend;
   import ui.prompt.PromptControl;
   
   public class QiHunPassTeamPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_itemVec:Vector.<DesperateTeamItem>;
      
      private var m_btnSure:SimpleButton;
      
      private var m_btnCancleSure:SimpleButton;
      
      private var m_btnMatch:SimpleButton;
      
      private var m_btnCancleMatch:SimpleButton;
      
      private var m_btnChallenge:SimpleButton;
      
      private var m_btnClose:SimpleButton;
      
      private var m_tabVec:Vector.<MovieClip>;
      
      private var m_modelType:MovieClip;
      
      private var m_mcSelect:MovieClip;
      
      private var m_mcSelectVec:Vector.<MovieClip>;
      
      private var m_mcReward:MovieClip;
      
      private var m_itemRewardVec:Vector.<QiHunPassGridItem>;
      
      private const MODEL_SELECT:Array = ["普通","精英","冒险","无双","炼狱"];
      
      private var _firstOpen:int = 0;
      
      private var _thirdOpen:int = 0;
      
      public function QiHunPassTeamPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:TextField = null;
         var _loc2_:MovieClip = null;
         _loc3_ = 0;
         m_itemVec = new Vector.<DesperateTeamItem>();
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            m_itemVec.push(new DesperateTeamItem(m_content["fla_mcItemInfo" + _loc4_] as MovieClip,_loc4_ + 1,7));
            _loc4_++;
         }
         m_btnSure = m_content["fla_btnSure"];
         m_btnSure.addEventListener("click",onSure);
         m_btnCancleSure = m_content["fla_btnCancleSure"];
         m_btnCancleSure.addEventListener("click",onCancleSure);
         m_btnMatch = m_content["fla_mcMatchUp"];
         m_btnMatch.addEventListener("click",onMatch);
         m_btnMatch.visible = false;
         m_btnChallenge = m_content["fla_btnChallenge"];
         m_btnChallenge.addEventListener("click",onChallenge);
         m_btnChallenge.visible = false;
         m_btnCancleMatch = m_content["fla_btnCancleMatch"];
         m_btnCancleMatch.addEventListener("click",onCancleMatch);
         m_btnCancleMatch.visible = false;
         m_btnClose = m_content["fla_btnClose"];
         m_btnClose.addEventListener("click",onCloseButton);
         m_modelType = m_content["fla_mcModel"];
         m_modelType.gotoAndStop(1);
         m_mcSelect = m_content["fla_mcSelect"];
         m_mcSelect.visible = false;
         m_mcSelect.buttonMode = true;
         m_mcSelectVec = new Vector.<MovieClip>();
         m_tabVec = new Vector.<MovieClip>();
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            _loc1_ = m_mcSelect["fla_mcItem" + (_loc3_ + 1)]["fla_txtName"];
            _loc1_.text = MODEL_SELECT[_loc3_];
            _loc1_.mouseEnabled = false;
            _loc2_ = m_mcSelect["fla_mcItem" + (_loc3_ + 1)]["fla_mcState"];
            _loc2_.gotoAndStop(1);
            m_mcSelect["fla_mcItem" + (_loc3_ + 1)].addEventListener("click",onSelectItemClick);
            m_mcSelectVec.push(m_mcSelect["fla_mcItem" + (_loc3_ + 1)]);
            m_mcSelectVec[_loc3_].buttonMode = true;
            if(_loc3_ < 3)
            {
               m_tabVec.push(m_content["fla_btnTab" + (_loc3_ + 1)]);
               m_tabVec[_loc3_].gotoAndStop(1);
               m_tabVec[_loc3_].addEventListener("click",onItemClick);
               m_tabVec[_loc3_].buttonMode = true;
            }
            _loc3_++;
         }
         m_tabVec[1].visible = false;
         m_mcReward = m_content["fla_mcReward"];
         m_mcReward.visible = false;
         m_itemRewardVec = new Vector.<QiHunPassGridItem>();
         _loc3_ = 0;
         while(_loc3_ < 10)
         {
            m_itemRewardVec.push(new QiHunPassGridItem(m_mcReward["fla_mcItem" + (_loc3_ + 1)] as MovieClip,_loc3_ + 1,2));
            _loc3_++;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function hideSelectPanel() : void
      {
         m_mcSelect.visible = false;
         _firstOpen = 0;
         if(m_tabVec && m_tabVec.length >= 2)
         {
            m_tabVec[0].gotoAndStop(1);
            m_tabVec[1].gotoAndStop(1);
         }
      }
      
      public function refresh(param1:int) : void
      {
         for each(var _loc2_:QiHunPassGridItem in m_itemRewardVec)
         {
            _loc2_.refresh(param1);
         }
      }
      
      private function onSelectItemClick(param1:MouseEvent) : void
      {
         var _loc4_:Object = null;
         var _loc3_:int = 0;
         var _loc5_:MovieClip = param1.currentTarget as MovieClip;
         var _loc2_:int = m_mcSelectVec.indexOf(_loc5_) + 1;
         if(!RoomControl.getInstance().stateData.isRoomOwner)
         {
            PromptControl.getInstance().autoDestroyText("只有队长才能进行操作");
            return;
         }
         if(_loc2_ <= 0)
         {
            return;
         }
         _loc4_ = QiHunPassControl.getInstance().getModelReward(QiHunPassControl.getInstance().m_selectPassIndex,_loc2_);
         if(_loc4_)
         {
            _loc3_ = int(_loc4_["AdId"]);
            if(!checkPassUnlockByAdId(_loc3_))
            {
               PromptControl.getInstance().autoDestroyText("难度未解锁");
               return;
            }
            QiHunPassSend.requestChangeRoom(_loc3_);
         }
      }
      
      public function update() : void
      {
         var _loc3_:MovieClip = null;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:int = QiHunPassControl.getInstance().m_selectPassIndex;
         var _loc4_:int = QiHunPassControl.getInstance().m_selectModelIndex;
         m_tabVec[0].visible = _loc5_ == 1;
         m_tabVec[1].visible = _loc5_ == 2;
         var _loc9_:int = QiHunPassControl.getInstance().m_gameOwnerSelectId > 0 ? QiHunPassControl.getInstance().m_gameOwnerSelectId : QiHunPassControl.getInstance().m_currentAdId;
         var _loc1_:Array = QiHunPassControl.getInstance().getModelRewardArr(_loc5_,_loc4_);
         var _loc2_:Boolean = RoomControl.getInstance().stateData.isRoomOwner;
         if(_loc9_ > 0)
         {
            _loc4_ = QiHunPassControl.getInstance().getModelIndexByAdId(_loc9_);
         }
         if(_loc4_ <= 0)
         {
            _loc4_ = QiHunPassControl.getInstance().m_selectModelIndex;
         }
         m_modelType.gotoAndStop(_loc4_);
         if(_loc9_ > 0)
         {
            QiHunPassControl.getInstance().m_currentAdId = _loc9_;
         }
         _loc8_ = 0;
         while(_loc8_ < m_mcSelectVec.length)
         {
            _loc3_ = m_mcSelectVec[_loc8_]["fla_mcState"];
            _loc3_.gotoAndStop(_loc8_ + 1 == _loc4_ && _loc2_ ? 2 : 1);
            _loc8_++;
         }
         _loc1_ = QiHunPassControl.getInstance().getModelRewardArr(_loc5_,_loc4_);
         m_mcSelect.mouseEnabled = _loc2_;
         m_mcSelect.mouseChildren = _loc2_;
         _firstOpen = m_mcSelect.visible ? 1 : 0;
         _thirdOpen = m_mcReward.visible ? 1 : 0;
         if(_firstOpen)
         {
            m_tabVec[0].gotoAndStop(2);
            m_tabVec[1].gotoAndStop(2);
         }
         else
         {
            m_tabVec[0].gotoAndStop(1);
            m_tabVec[1].gotoAndStop(1);
         }
         if(_thirdOpen)
         {
            m_tabVec[2].gotoAndStop(2);
         }
         else
         {
            m_tabVec[2].gotoAndStop(1);
         }
         _loc7_ = 0;
         while(_loc7_ < 3)
         {
            m_itemVec[_loc7_].update();
            _loc7_++;
         }
         _loc6_ = 0;
         while(_loc6_ < 10)
         {
            m_itemRewardVec[_loc6_].update(_loc1_[_loc6_]);
            _loc6_++;
         }
         if(RoomControl.getInstance().stateData.isRoomOwner)
         {
            m_btnMatch.visible = QiHunPassControl.getInstance().m_currentMatchState == 0;
            m_btnCancleMatch.visible = QiHunPassControl.getInstance().m_currentMatchState == 1;
            m_btnChallenge.visible = true;
         }
         else
         {
            m_btnMatch.visible = false;
            m_btnCancleMatch.visible = false;
            m_btnChallenge.visible = false;
            this.m_btnSure.visible = RoomControl.getInstance().stateData.state == 0 && checkCurrentPassUnlock();
            this.m_btnCancleSure.visible = RoomControl.getInstance().stateData.state == 1;
         }
         var _loc10_:Boolean = RoomControl.getInstance().isInRoom;
         this.m_content.visible = _loc10_;
      }
      
      private function onCloseButton(param1:MouseEvent) : void
      {
         _firstOpen = 0;
         _thirdOpen = 0;
         m_mcSelect.visible = false;
         m_mcReward.visible = false;
         if(m_tabVec && m_tabVec.length >= 3)
         {
            m_tabVec[0].gotoAndStop(1);
            m_tabVec[1].gotoAndStop(1);
            m_tabVec[2].gotoAndStop(1);
         }
         if(RoomControl.getInstance().isInRoom)
         {
            QiHunPassControl.getInstance().exitRoom();
         }
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         if(!checkAllPlayerPassUnlock())
         {
            PromptControl.getInstance().autoDestroyText("队伍有人未解锁难度");
            return;
         }
         if(RoomControl.getInstance().checkCanEnter(RoomControl.getInstance().stateData.roomType))
         {
            if(RoomControl.getInstance().stateData.state == 0)
            {
               RoomControl.getInstance().requestChangeReadyState(1);
            }
         }
      }
      
      private function onCancleSure(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().stateData.state == 1)
         {
            RoomControl.getInstance().requestChangeReadyState(0);
         }
      }
      
      private function onMatch(param1:MouseEvent) : void
      {
         if(!checkAllPlayerPassUnlock())
         {
            PromptControl.getInstance().autoDestroyText("队伍有人未解锁难度");
            return;
         }
         QiHunPassSend.requestMatch(1);
      }
      
      private function onCancleMatch(param1:MouseEvent) : void
      {
         QiHunPassSend.requestMatch(0);
      }
      
      private function onChallenge(param1:MouseEvent) : void
      {
         if(!checkAllPlayerPassUnlock())
         {
            PromptControl.getInstance().autoDestroyText("队伍有人未解锁难度");
            return;
         }
         if(QiHunPassControl.getInstance().m_currentMatchState == 1)
         {
            PromptControl.getInstance().autoDestroyText("当前处于匹配状态中");
            return;
         }
         if(!RoomControl.getInstance().stateData.isAllReady)
         {
            PromptControl.getInstance().autoDestroyText("还有队员处于未准备状态");
            return;
         }
         var _loc2_:int = QiHunPassControl.getInstance().m_currentAdId;
         var _loc3_:AdventureData = AdventureModel.getInstance().getDataById(_loc2_);
         if(_loc3_.vit > GameData.me.nowVit)
         {
            PromptControl.getInstance().autoDestroyText("活力值不足");
            return;
         }
         RoomControl.getInstance().requestEnterPass(_loc2_);
      }
      
      private function checkCurrentPassUnlock() : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:RoomPlayerItemData = null;
         var _loc7_:int = 0;
         var _loc1_:int = QiHunPassControl.getInstance().m_gameOwnerSelectId > 0 ? QiHunPassControl.getInstance().m_gameOwnerSelectId : QiHunPassControl.getInstance().m_currentAdId;
         var _loc6_:int = QiHunPassControl.getInstance().getModelIndexByAdId(_loc1_);
         var _loc2_:Array = QiHunPassControl.getInstance().m_playerList;
         if(_loc6_ <= 1)
         {
            return true;
         }
         if(RoomControl.getInstance().stateData)
         {
            _loc4_ = 0;
            _loc5_ = 1;
            while(_loc5_ <= 3)
            {
               _loc3_ = RoomControl.getInstance().stateData.getRoomPlayerByIndex(_loc5_);
               if(_loc3_ != null && _loc3_.playerData != null)
               {
                  _loc4_++;
               }
               _loc5_++;
            }
            if(_loc4_ <= 1)
            {
               return checkPassUnlockByAdId(_loc1_);
            }
         }
         if(!_loc2_ || !GameData.me)
         {
            return false;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            if(int(_loc2_[_loc7_][0]) == GameData.me.id)
            {
               return int(_loc2_[_loc7_][2]) != 0;
            }
            _loc7_++;
         }
         return false;
      }
      
      private function checkPassUnlockByAdId(param1:int) : Boolean
      {
         var _loc2_:int = QiHunPassControl.getInstance().getModelIndexByAdId(param1);
         if(_loc2_ <= 1)
         {
            return true;
         }
         return QiHunPassControl.getInstance().checkPrevModelPassFinished(QiHunPassControl.getInstance().m_selectPassIndex,_loc2_) && GameData.me && GameData.me.level >= 100;
      }
      
      private function checkAllPlayerPassUnlock() : Boolean
      {
         var _loc5_:RoomPlayerItemData = null;
         var _loc3_:Boolean = false;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc1_:int = QiHunPassControl.getInstance().m_gameOwnerSelectId > 0 ? QiHunPassControl.getInstance().m_gameOwnerSelectId : QiHunPassControl.getInstance().m_currentAdId;
         var _loc6_:int = QiHunPassControl.getInstance().getModelIndexByAdId(_loc1_);
         var _loc2_:Array = QiHunPassControl.getInstance().m_playerList;
         var _loc4_:int = 0;
         if(_loc6_ <= 1)
         {
            return true;
         }
         if(!_loc2_ || !RoomControl.getInstance().stateData)
         {
            return false;
         }
         _loc7_ = 1;
         while(_loc7_ <= 3)
         {
            _loc5_ = RoomControl.getInstance().stateData.getRoomPlayerByIndex(_loc7_);
            if(_loc5_ != null && _loc5_.playerData != null)
            {
               _loc4_++;
            }
            _loc7_++;
         }
         if(_loc4_ <= 1)
         {
            return checkCurrentPassUnlock();
         }
         _loc7_ = 1;
         while(_loc7_ <= 3)
         {
            _loc5_ = RoomControl.getInstance().stateData.getRoomPlayerByIndex(_loc7_);
            if(!(_loc5_ == null || _loc5_.playerData == null))
            {
               _loc3_ = false;
               _loc8_ = 0;
               while(_loc8_ < _loc2_.length)
               {
                  if(int(_loc2_[_loc8_][0]) == _loc5_.playerData.id)
                  {
                     _loc3_ = true;
                     if(int(_loc2_[_loc8_][2]) == 0)
                     {
                        return false;
                     }
                     break;
                  }
                  _loc8_++;
               }
               if(!_loc3_)
               {
                  return false;
               }
            }
            _loc7_++;
         }
         return true;
      }
      
      private function onItemClick(param1:MouseEvent) : void
      {
         var _loc3_:int = m_tabVec.indexOf(MovieClip(param1.currentTarget)) + 1;
         var _loc2_:Boolean = RoomControl.getInstance().stateData.isRoomOwner;
         if(_loc2_)
         {
            if(_loc3_ == 1 || _loc3_ == 2)
            {
               _firstOpen = !_firstOpen;
               m_tabVec[0].gotoAndStop(_firstOpen ? 2 : 1);
               m_tabVec[1].gotoAndStop(_firstOpen ? 2 : 1);
               m_mcSelect.visible = _firstOpen;
               m_mcReward.visible = false;
               m_tabVec[2].gotoAndStop(1);
               _thirdOpen = 0;
            }
            else if(_loc3_ == 3)
            {
               _thirdOpen = !_thirdOpen;
               m_mcSelect.visible = false;
               m_tabVec[2].gotoAndStop(_thirdOpen ? 2 : 1);
               m_mcReward.visible = _thirdOpen;
               m_tabVec[0].gotoAndStop(1);
               m_tabVec[1].gotoAndStop(1);
               _firstOpen = 0;
            }
         }
         else
         {
            if(_loc3_ == 1 || _loc3_ == 2)
            {
               PromptControl.getInstance().autoDestroyText("只有队长能进行操作");
               return;
            }
            if(_loc3_ == 3)
            {
               m_mcSelect.visible = false;
               _thirdOpen = !_thirdOpen;
               m_tabVec[2].gotoAndStop(_thirdOpen ? 2 : 1);
               m_mcReward.visible = _thirdOpen;
               m_tabVec[0].gotoAndStop(1);
               m_tabVec[1].gotoAndStop(1);
               _firstOpen = 0;
            }
         }
      }
   }
}

