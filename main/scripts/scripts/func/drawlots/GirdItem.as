package func.drawlots
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.guardianHeart.GuardianHeartControl;
   import func.guardianHeart.GuardianHeartSend;
   import func.newYear2026.NewYear2026Control;
   import func.newYear2026.NewYear2026Send;
   import func.signGift.SignGiftControl;
   import func.signGift.SignGiftSend;
   import newFunc.iceCreamParty.IceCreamPartyControl;
   import newFunc.iceCreamParty.IceCreamPartySend;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class GirdItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_type:int;
      
      private var m_mcHad:MovieClip;
      
      private var m_btnBuQian:SimpleButton;
      
      private var m_mcBuQian:MovieClip;
      
      private var m_gridReward:F_absGrid;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_data:Object;
      
      private var m_areaState:Boolean;
      
      private var COUNT:Array = [];
      
      private var AREA:Array = [];
      
      private var m_totalSignDay:int;
      
      private var m_state:int = 0;
      
      public function GirdItem(param1:MovieClip, param2:int, param3:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_type = param3;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc5_:Object = null;
         var _loc11_:Array = null;
         var _loc3_:Object = null;
         var _loc14_:Array = null;
         var _loc2_:Object = null;
         var _loc15_:Array = null;
         var _loc1_:Object = null;
         var _loc12_:Array = null;
         var _loc6_:Array = null;
         var _loc10_:Object = null;
         var _loc13_:Array = null;
         var _loc9_:Object = null;
         var _loc4_:Array = null;
         var _loc8_:Object = null;
         var _loc7_:Array = null;
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_gridReward = new F_absGrid(0,m_content["fla_grid"]);
         m_mcRedPoint = m_content["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         m_gridReward.addEventListener("click",onGetGridReward);
         m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
         if(m_type == 1)
         {
            _loc5_ = DrawLotsControl.getInstance().getLotteryRewardDataById(1);
            _loc11_ = CommonUtils.readRewardArrFromXML(_loc5_["ProR" + m_index]);
            m_gridReward.addOrUpdateIcon(_loc11_[0]);
            COUNT = String(_loc5_["ProArr"]).split(",");
         }
         if(m_type == 2)
         {
            _loc3_ = DrawLotsControl.getInstance().getAreaRewardDataById(m_index);
            _loc14_ = CommonUtils.readRewardArrFromXML(_loc3_["Reward"]);
            m_gridReward.addOrUpdateIcon(_loc14_[0]);
            AREA = String(_loc3_["Area"]).split(",");
         }
         if(m_type == 3)
         {
            _loc2_ = DrawLotsControl.getInstance().getLotteryRewardDataById(2);
            _loc15_ = CommonUtils.readRewardArrFromXML(_loc2_["ProR" + m_index]);
            m_gridReward.addOrUpdateIcon(_loc15_[0]);
            COUNT = String(_loc2_["ProArr"]).split(",");
         }
         if(m_type == 4)
         {
            _loc1_ = GuardianHeartControl.getInstance().getSignRewardById(m_index + 8);
            _loc12_ = CommonUtils.readRewardArrFromXML(_loc1_["RewardList"]);
            m_gridReward.addOrUpdateIcon(_loc12_[0]);
            m_totalSignDay = _loc1_["Day"];
         }
         if(m_type == 5)
         {
            _loc6_ = SignGiftControl.getInstance().DAY_LIST;
            _loc10_ = SignGiftControl.getInstance().getDataById(_loc6_[m_index - 1]);
            _loc13_ = CommonUtils.readRewardArrFromXML(_loc10_["AccumulateReward"]);
            m_gridReward.addOrUpdateIcon(_loc13_[0]);
            m_totalSignDay = _loc6_[m_index - 1];
         }
         if(m_type == 6)
         {
            _loc9_ = SignGiftControl.getInstance().getDataById(m_index);
            _loc4_ = CommonUtils.readRewardArrFromXML(_loc9_["Reward"]);
            m_gridReward.addOrUpdateIcon(_loc4_[0]);
            m_totalSignDay = _loc9_["Day"];
            m_btnBuQian = m_content["fla_btnBuQian"];
            m_btnBuQian.visible = false;
            m_mcBuQian = m_content["fla_mcBuQian"];
            m_mcBuQian.visible = false;
            m_mcBuQian.mouseEnabled = false;
         }
         if(m_type == 7)
         {
            _loc8_ = IceCreamPartyControl.getInstance().getMonopolyDataById(1);
            _loc7_ = CommonUtils.readRewardArrFromXML(_loc8_["ProR" + m_index]);
            m_gridReward.addOrUpdateIcon(_loc7_[0]);
            COUNT = String(_loc8_["ProArr"]).split(",");
         }
      }
      
      public function update() : void
      {
         var _loc1_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         _loc1_ = null;
         _loc5_ = 0;
         _loc1_ = null;
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         _loc1_ = null;
         _loc5_ = 0;
         _loc1_ = null;
         _loc5_ = 0;
         _loc1_ = null;
         _loc2_ = 0;
         if(m_type == 1)
         {
            if(COUNT[m_index - 1] <= NewYear2026Control.getInstance().m_totalDrawLotCount)
            {
               m_gridReward.content.filters = null;
               _loc1_ = NewYear2026Control.getInstance().m_cardRewardList;
               m_mcRedPoint.visible = true;
               m_mcHad.visible = false;
               if(_loc1_.length > 0)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _loc1_.length)
                  {
                     if(_loc1_[_loc5_] == m_index)
                     {
                        m_mcRedPoint.visible = false;
                        m_mcHad.visible = true;
                     }
                     _loc5_++;
                  }
               }
            }
            else
            {
               m_mcRedPoint.visible = false;
               m_mcHad.visible = false;
               m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
         if(m_type == 2)
         {
            m_areaState = this.ifAreaCanGetReward();
            if(m_areaState)
            {
               m_gridReward.content.filters = null;
               _loc4_ = DrawLotsControl.getInstance().m_areaList;
               m_mcRedPoint.visible = true;
               m_mcHad.visible = false;
               if(_loc4_.length > 0)
               {
                  _loc6_ = 0;
                  while(_loc6_ < _loc4_.length)
                  {
                     if(_loc4_[_loc6_] == m_index)
                     {
                        m_mcRedPoint.visible = false;
                        m_mcHad.visible = true;
                     }
                     _loc6_++;
                  }
               }
            }
            else
            {
               m_mcRedPoint.visible = false;
               m_mcHad.visible = false;
               m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
         if(m_type == 3)
         {
            if(COUNT[m_index - 1] <= NewYear2026Control.getInstance().m_totalChanllengCount)
            {
               m_gridReward.content.filters = null;
               _loc1_ = NewYear2026Control.getInstance().m_proRewardLits;
               m_mcRedPoint.visible = true;
               m_mcHad.visible = false;
               if(_loc1_.length > 0)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _loc1_.length)
                  {
                     if(_loc1_[_loc5_] == m_index)
                     {
                        m_mcRedPoint.visible = false;
                        m_mcHad.visible = true;
                     }
                     _loc5_++;
                  }
               }
            }
            else
            {
               m_mcRedPoint.visible = false;
               m_mcHad.visible = false;
               m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
         if(m_type == 4)
         {
            if(m_totalSignDay <= GuardianHeartControl.getInstance().m_signCountTotal)
            {
               _loc1_ = GuardianHeartControl.getInstance().m_signTotalReward;
               m_gridReward.content.filters = null;
               m_mcRedPoint.visible = true;
               m_mcHad.visible = false;
               if(_loc1_.length > 0)
               {
                  _loc2_ = 0;
                  while(_loc2_ < _loc1_.length)
                  {
                     if(_loc1_[_loc2_] == m_totalSignDay)
                     {
                        m_mcRedPoint.visible = false;
                        m_mcHad.visible = true;
                     }
                     _loc2_++;
                  }
               }
            }
            else
            {
               m_mcRedPoint.visible = false;
               m_mcHad.visible = false;
               m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
         if(m_type == 5)
         {
            _loc3_ = SignGiftControl.getInstance().DAY_LIST;
            m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
            m_mcHad.visible = false;
            m_mcRedPoint.visible = false;
            if(SignGiftControl.getInstance().m_signDay >= _loc3_[m_index - 1])
            {
               m_gridReward.content.filters = null;
               m_mcRedPoint.visible = true;
            }
            _loc1_ = SignGiftControl.getInstance().m_totalList;
            if(_loc1_.length > 0)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc1_.length)
               {
                  if(_loc1_[_loc5_] == _loc3_[m_index - 1])
                  {
                     m_mcHad.visible = true;
                     m_mcRedPoint.visible = false;
                  }
                  _loc5_++;
               }
            }
         }
         if(m_type == 6)
         {
            m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
            m_mcBuQian.visible = false;
            _loc1_ = SignGiftControl.getInstance().m_signList;
            _loc5_ = 0;
            while(_loc5_ < _loc1_.length)
            {
               if(_loc1_[_loc5_][0] == m_index)
               {
                  this.m_state = _loc1_[_loc5_][1];
               }
               _loc5_++;
            }
            if(this.m_state == 1 || this.m_state == 2)
            {
               m_gridReward.content.filters = null;
            }
            else if(SignGiftControl.getInstance().m_signDay >= m_index)
            {
               m_gridReward.content.filters = null;
            }
            else
            {
               m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
            }
            m_mcHad.visible = this.m_state == 2;
            m_mcRedPoint.visible = this.m_state == 1;
            m_mcBuQian.visible = this.m_state == 0 && SignGiftControl.getInstance().m_currentDay >= m_index;
         }
         if(m_type == 7)
         {
            if(COUNT[m_index - 1] <= IceCreamPartyControl.getInstance().m_totalCount)
            {
               _loc1_ = IceCreamPartyControl.getInstance().m_proList;
               m_gridReward.content.filters = null;
               m_mcRedPoint.visible = true;
               m_mcHad.visible = false;
               if(_loc1_.length > 0)
               {
                  _loc2_ = 0;
                  while(_loc2_ < _loc1_.length)
                  {
                     if(_loc1_[_loc2_] == m_index)
                     {
                        m_mcRedPoint.visible = false;
                        m_mcHad.visible = true;
                     }
                     _loc2_++;
                  }
               }
            }
            else
            {
               m_mcRedPoint.visible = false;
               m_mcHad.visible = false;
               m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
            }
         }
      }
      
      private function ifAreaCanGetReward() : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:Boolean = false;
         _loc4_ = 0;
         while(_loc4_ < AREA.length)
         {
            _loc5_ = DrawLotsControl.getInstance().m_pingtuList;
            _loc2_ = int(AREA[_loc4_]);
            if(_loc5_[_loc2_ - 1] == 1)
            {
               _loc1_ += 1;
            }
            _loc4_++;
         }
         return _loc1_ == AREA.length;
      }
      
      private function onGetGridReward(param1:MouseEvent) : void
      {
         var _dataList:Array;
         var _prompt:PromptMsgCanCallBack;
         var onOk:*;
         var evt:MouseEvent = param1;
         if(m_type == 1)
         {
            NewYear2026Send.requestProReward(1,m_index);
         }
         if(m_type == 2)
         {
         }
         if(m_type == 3)
         {
            NewYear2026Send.requestProReward(2,m_index);
         }
         if(m_type == 4)
         {
            GuardianHeartSend.requestSignReward(3,m_totalSignDay);
         }
         if(m_type == 5)
         {
            _dataList = SignGiftControl.getInstance().DAY_LIST;
            SignGiftSend.requestGetReward(1,_dataList[m_index - 1]);
         }
         if(m_type == 6)
         {
            if(this.m_state == 0 && SignGiftControl.getInstance().m_currentDay >= m_index)
            {
               onOk = function():void
               {
                  SignGiftSend.requestRetroReward(m_index);
               };
               _prompt = new PromptMsgCanCallBack("是否花费10元宝进行补签？","提示",2,onOk);
               _prompt.yesLabel = "确定";
               _prompt.noLabel = "取消";
               PromptWindowControl.getInstance().prompt(_prompt);
            }
            else
            {
               SignGiftSend.requestGetReward(0,m_index);
            }
         }
         if(m_type == 7)
         {
            IceCreamPartySend.requestMonopolyProReward(m_index);
         }
      }
      
      private function onBtnBuQian(param1:MouseEvent) : void
      {
      }
   }
}

