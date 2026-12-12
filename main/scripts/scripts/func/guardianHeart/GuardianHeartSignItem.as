package func.guardianHeart
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class GuardianHeartSignItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_type:int;
      
      private var m_mcDay:MovieClip;
      
      private var m_mcHad:MovieClip;
      
      private var m_btnGet:SimpleButton;
      
      private var m_btnBuQian:SimpleButton;
      
      private var m_grid:F_absGrid;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_needOnlineTime:int;
      
      private var m_selectCardType:int;
      
      private var m_cardList:Array;
      
      private var m_ifCanBuQian:int = 1;
      
      private var dayArr:Array = [2,3,4,5,6,0,1];
      
      public function GuardianHeartSignItem(param1:MovieClip, param2:int, param3:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         m_type = param3;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcDay = m_content["fla_mcDay"];
         m_mcDay.gotoAndStop(m_index);
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_grid1 = new F_absGrid(0,m_content["fla_grid1"]);
         if(m_type == 2)
         {
            m_grid2 = new F_absGrid(0,m_content["fla_grid2"]);
         }
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_btnGet = m_content["fla_btnGet"];
         m_btnGet.addEventListener("click",onBtnClick1);
         m_btnBuQian = m_content["fla_btnBuQian"];
         m_btnBuQian.addEventListener("click",onBtnClick2);
         m_btnBuQian.visible = false;
         m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
      }
      
      public function update() : void
      {
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         var _loc7_:Array = null;
         var _loc4_:int = 0;
         var _loc13_:Vector.<PropBaseData> = undefined;
         var _loc5_:Array = null;
         var _loc11_:int = 0;
         var _loc14_:int = 0;
         var _loc12_:Array = null;
         var _loc9_:PropBaseData = null;
         var _loc15_:PropBaseData = null;
         var _loc8_:PropBaseData = null;
         var _loc6_:Array = null;
         var _loc10_:int = 0;
         m_btnGet.visible = true;
         m_btnBuQian.visible = false;
         m_btnBuQian.filters = null;
         m_mcHad.visible = false;
         m_ifCanBuQian = 1;
         var _loc3_:int = GuardianHeartControl.getInstance().m_weekType;
         if(m_type == 1)
         {
            _loc1_ = GuardianHeartControl.getInstance().getDataById(m_index,_loc3_);
            _loc2_ = GuardianHeartControl.getInstance().m_signCountWeek;
            _loc7_ = GuardianHeartControl.getInstance().m_signReward;
            if(this.checkIfCanBuQian())
            {
               m_btnBuQian.visible = true;
            }
            else
            {
               m_btnBuQian.visible = false;
               m_ifCanBuQian = 0;
            }
            if(_loc2_ >= m_index)
            {
               m_btnGet.filters = null;
               m_btnBuQian.visible = false;
            }
            else
            {
               m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
            }
            _loc4_ = 0;
            while(_loc4_ < _loc7_.length)
            {
               if(_loc7_[_loc4_] == m_index)
               {
                  m_btnGet.visible = false;
                  m_btnBuQian.visible = false;
                  m_mcHad.visible = true;
               }
               _loc4_++;
            }
         }
         if(m_type == 2)
         {
            if(_loc3_ == 2)
            {
               _loc1_ = GuardianHeartControl.getInstance().getOnlineDataById(m_index + 8,_loc3_);
            }
            else
            {
               _loc1_ = GuardianHeartControl.getInstance().getOnlineDataById(m_index,_loc3_);
            }
            m_btnBuQian.visible = false;
         }
         m_selectCardType = GuardianHeartControl.getInstance()._currentCardPage;
         if(m_type == 3)
         {
            _loc1_ = GuardianHeartControl.getInstance().getCardRewardByDay(m_selectCardType);
         }
         if(_loc1_ != null)
         {
            if(m_type == 3)
            {
               m_cardList = [];
               _loc13_ = StringUtil.readRewardVecFromXML(_loc1_["Day" + m_index]);
               m_grid.addOrUpdateIcon(_loc13_[0]);
               m_grid1.addOrUpdateIcon(_loc13_[1]);
               _loc5_ = GuardianHeartControl.getInstance().m_cardReward;
               _loc11_ = 0;
               while(_loc11_ < _loc5_.length)
               {
                  if(_loc5_[_loc11_][0] == m_selectCardType)
                  {
                     m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
                     if(_loc5_[_loc11_][1] >= m_index)
                     {
                        m_btnGet.filters = null;
                        m_btnGet.visible = true;
                     }
                     if(m_index == 8 && _loc5_[_loc11_][2])
                     {
                        m_btnGet.filters = null;
                     }
                     m_cardList = _loc5_[_loc11_][4];
                     _loc14_ = 0;
                     while(_loc14_ < 8)
                     {
                        if(m_cardList[_loc14_] == 1 && _loc14_ + 1 == m_index)
                        {
                           m_btnGet.visible = false;
                           m_mcHad.visible = true;
                        }
                        _loc14_++;
                     }
                  }
                  _loc11_++;
               }
            }
            else
            {
               _loc12_ = StringUtil.extractStringToArrayInArray(_loc1_["RewardList"]);
               _loc9_ = GameData.g_propList.getProp(_loc12_[0][0]);
               _loc9_.curHeapNum = _loc12_[0][1];
               m_grid.addOrUpdateIcon(_loc9_);
               _loc15_ = GameData.g_propList.getProp(_loc12_[1][0]);
               _loc15_.curHeapNum = _loc12_[1][1];
               m_grid1.addOrUpdateIcon(_loc15_);
               if(m_type == 2)
               {
                  _loc8_ = GameData.g_propList.getProp(_loc12_[2][0]);
                  _loc8_.curHeapNum = _loc12_[2][1];
                  m_grid2.addOrUpdateIcon(_loc8_);
                  m_needOnlineTime = int(_loc1_["Min"]);
                  _loc6_ = GuardianHeartControl.getInstance().m_onlineReward;
                  if(GuardianHeartControl.getInstance().m_onlineMinTotal >= m_needOnlineTime)
                  {
                     m_btnGet.filters = null;
                  }
                  else
                  {
                     m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
                  }
                  _loc10_ = 0;
                  while(_loc10_ < _loc6_.length)
                  {
                     if(_loc6_[_loc10_] == m_needOnlineTime)
                     {
                        m_btnGet.visible = false;
                        m_mcHad.visible = true;
                     }
                     _loc10_++;
                  }
               }
            }
         }
      }
      
      private function onBtnClick1(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(m_type == 1)
         {
            _loc2_ = GuardianHeartControl.getInstance().m_weekType;
            GuardianHeartSend.requestSignReward(_loc2_,m_index);
         }
         if(m_type == 2)
         {
            GuardianHeartSend.requestOnlineReward(m_needOnlineTime);
         }
         if(m_type == 3)
         {
            GuardianHeartSend.requestCardReward(m_selectCardType,m_index);
         }
      }
      
      private function onBtnClick2(param1:MouseEvent) : void
      {
         var _prompt:PromptMsgCanCallBack;
         var onOk:*;
         var evt:MouseEvent = param1;
         if(m_type == 1)
         {
            onOk = function():void
            {
               GuardianHeartSend.requestRetroReward();
            };
            if(m_ifCanBuQian == 0)
            {
               PromptControl.getInstance().autoDestroyText("请先补签前一天");
               return;
            }
            _prompt = new PromptMsgCanCallBack("是否花费10元宝进行补签？","提示",2,onOk);
            _prompt.yesLabel = "确定";
            _prompt.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_prompt);
         }
      }
      
      private function checkIfCanBuQian() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:Date = DateManage.getInstance().getCheckedNowTime();
         var _loc7_:Date = new Date(_loc1_.time + 28800000);
         var _loc8_:int = _loc7_.dayUTC;
         var _loc3_:int = int(dayArr[_loc8_]);
         var _loc4_:int = GuardianHeartControl.getInstance().m_signCountWeek;
         var _loc5_:int = 7 - _loc3_ - 1;
         var _loc6_:int = 4 - _loc4_ - _loc5_;
         if(_loc6_ > 0 && m_index == _loc4_ + 1)
         {
            _loc2_ = true;
         }
         return _loc2_;
      }
   }
}

