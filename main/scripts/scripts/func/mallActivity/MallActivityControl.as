package func.mallActivity
{
   import control.HintTextControl;
   import control.gp.GPControl;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import func.mallActivity.activityPanel.ChuoChuoWoActivityPanel;
   import func.mallActivity.activityPanel.SpringBackActivity;
   import net.protocol.mallActivity.Send;
   import ui.prompt.PromptControl;
   import utils.baseAnimation.AnimationFactory;
   import utils.baseAnimation.AnimationFlowContainer;
   import utils.baseAnimation.event.FlowEvent;
   import utils.baseAnimation.flow.IFlow;
   import wx.core.UIComponent;
   
   public class MallActivityControl
   {
      
      public static const IS_ACTIVITY_OPEN:Boolean = false;
      
      private static var g_instance:MallActivityControl;
      
      public static const IS_SPRING_ACTIVITY_OPEN:Boolean = false;
      
      private var m_rewardStateArr:Array;
      
      private var m_usedGold:int;
      
      private var m_rewardPanel:IMallActivityPanel;
      
      private var m_gotGold:int;
      
      private var m_gotProp:int;
      
      private var m_showFirstId:int = 1;
      
      private var m_showSecondId:int = 2;
      
      private var m_mask:UIComponent;
      
      private var m_container:AnimationFlowContainer;
      
      private var m_panelSpringBack:SpringBackActivity;
      
      public function MallActivityControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("MallActivityControl是单例");
         }
      }
      
      public static function getInstance() : MallActivityControl
      {
         if(g_instance == null)
         {
            g_instance = new MallActivityControl();
         }
         return g_instance;
      }
      
      public function initPanel(param1:MovieClip) : void
      {
         if(param1)
         {
            param1.visible = false;
         }
      }
      
      public function set panelVisible(param1:Boolean) : void
      {
         if(m_rewardPanel)
         {
            m_rewardPanel.visible = param1;
            if(param1)
            {
               this.refresh();
            }
         }
      }
      
      public function refresh() : void
      {
      }
      
      public function receiveStateInfo(param1:Array, param2:int) : void
      {
         m_rewardStateArr = param1;
         this.checkShowFirstId();
         m_usedGold = param2;
         PromptControl.getInstance().debugText("收到商城活动信息：已花费元宝:" + param2);
         this.refresh();
      }
      
      public function receiveCount(param1:int) : void
      {
         m_usedGold = param1;
         PromptControl.getInstance().debugText("收到商城活动花费元宝更新:" + param1);
         this.refresh();
      }
      
      public function receiveRewardResult(param1:int, param2:int) : void
      {
         if(param2 == 0)
         {
            showGetGoldMovie();
            if(!this.m_rewardStateArr)
            {
               this.m_rewardStateArr = [];
            }
            this.m_rewardStateArr[param1] = true;
            this.checkShowFirstId();
            this.refresh();
         }
         else
         {
            switch(param2 - 1)
            {
               case 0:
                  HintTextControl.getInstance().showMsgById(2501);
                  break;
               case 1:
                  HintTextControl.getInstance().showMsgById(2502);
                  break;
               case 2:
                  HintTextControl.getInstance().showMsgById(2503);
                  break;
               case 3:
                  if(GPControl.getInstance().myGPData.vipLevel >= 5)
                  {
                     HintTextControl.getInstance().showMsgById(2506);
                  }
                  else
                  {
                     HintTextControl.getInstance().showMsgById(2504,GPControl.getInstance().openQuickPayPanel);
                  }
                  break;
               default:
                  HintTextControl.getInstance().showMsgById(2505);
            }
            Send.requestMallActivityInfo();
         }
      }
      
      public function getRewardState(param1:int) : MallActivityRewardInfo
      {
         var _loc2_:MallActivityRewardInfo = new MallActivityRewardInfo();
         _loc2_.rewardData = MallActivityDataControl.getInstance().getRewardData(param1);
         if(this.m_rewardStateArr && this.m_rewardStateArr[param1])
         {
            _loc2_.state = 2;
         }
         else if(this.m_usedGold >= _loc2_.rewardData.count)
         {
            _loc2_.state = 1;
         }
         else
         {
            _loc2_.restGold = _loc2_.rewardData.count - this.m_usedGold;
            _loc2_.state = 0;
         }
         return _loc2_;
      }
      
      public function getCurShowRewardInfo() : MallActivityRewardInfo
      {
         return getRewardState(MallActivityDataControl.getInstance().rewardCount);
      }
      
      public function getshowIdByIndex(param1:int) : int
      {
         switch(param1)
         {
            case 0:
               return this.m_showFirstId;
            case 1:
               return this.m_showSecondId;
            default:
               return 1 + param1;
         }
      }
      
      public function get usedGold() : int
      {
         return this.m_usedGold;
      }
      
      public function requestGetReward(param1:int) : void
      {
         Send.requestGetMallActivityReward(param1);
      }
      
      public function checkShowFirstId() : void
      {
         var _loc3_:int = 0;
         this.checkGotGold();
         if(!this.m_rewardStateArr)
         {
            this.m_showFirstId = 1;
            this.m_showSecondId = 2;
            return;
         }
         var _loc1_:int = MallActivityDataControl.getInstance().rewardCount;
         var _loc2_:int = 0;
         _loc3_ = 1;
         while(_loc3_ < _loc1_)
         {
            if(!this.m_rewardStateArr[_loc3_])
            {
               if(++_loc2_ != 1)
               {
                  this.m_showSecondId = _loc3_;
                  return;
               }
               this.m_showFirstId = _loc3_;
            }
            _loc3_++;
         }
         if(_loc2_ == 0)
         {
            this.m_showFirstId = _loc1_ - 1;
            this.m_showSecondId = _loc1_;
         }
         else
         {
            this.m_showSecondId = _loc1_;
         }
      }
      
      public function checkGotGold() : void
      {
         var _loc4_:int = 0;
         var _loc5_:MallActivityRewardData = null;
         var _loc1_:Array = null;
         var _loc3_:Array = null;
         var _loc2_:int = MallActivityDataControl.getInstance().rewardCount;
         m_gotGold = 0;
         m_gotProp = 0;
         _loc4_ = 1;
         while(_loc4_ <= _loc2_)
         {
            if(this.m_rewardStateArr[_loc4_])
            {
               _loc5_ = MallActivityDataControl.getInstance().getRewardData(_loc4_);
               _loc1_ = _loc5_.rewardList;
               for each(_loc3_ in _loc1_)
               {
                  if(_loc3_[0] == 3)
                  {
                     m_gotGold += _loc3_[1];
                  }
                  else
                  {
                     m_gotProp += _loc3_[1];
                  }
               }
            }
            _loc4_++;
         }
      }
      
      public function get gotGold() : int
      {
         return this.m_gotGold;
      }
      
      public function get gotProp() : int
      {
         return this.m_gotProp;
      }
      
      public function showGetGoldMovie() : void
      {
         if(!m_mask)
         {
            m_mask = new UIComponent();
            m_mask.layer = 9;
            m_mask.hasMask = true;
         }
         if(!m_container)
         {
            m_container = new AnimationFlowContainer();
         }
         var _loc1_:IFlow = AnimationFactory.getMcAnimation("Fla_MallActivity_Movie_GetReward",new Point(7,-188),m_mask);
         m_mask.show();
         m_container.addFlow(0,_loc1_);
         m_container.addEventListener("COMPLETE",onMovieEnd);
         m_container.start();
      }
      
      private function onMovieEnd(param1:FlowEvent) : void
      {
         m_mask.hide();
         m_container.removeEventListener("COMPLETE",onMovieEnd);
         m_container = null;
         m_mask = null;
      }
      
      public function initSpringPanel(param1:MovieClip) : void
      {
         if(param1)
         {
            param1.visible = false;
         }
      }
      
      public function set springPanelVisible(param1:Boolean) : void
      {
         if(m_panelSpringBack != null)
         {
            m_panelSpringBack.setVisible(false);
         }
      }
      
      public function springBackRefresh() : void
      {
      }
   }
}

