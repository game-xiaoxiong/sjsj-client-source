package func.MieMieYear.ui
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.MieMieYear.MieMieYearControl;
   import func.MieMieYear.data.MieMieYearRedBagTreeData;
   import func.MieMieYear.protocal.MieMieYearSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.DisplayObjectUtils;
   
   public class MieMieYearRedBagHang extends CommonWindow
   {
      
      private var m_txtName:F_label;
      
      private var m_txtNum:F_label;
      
      private var m_mcPinkBagNum:MovieClip;
      
      private var m_mcRedBagNum:MovieClip;
      
      private var m_mcHand:MovieClip;
      
      private var m_vecRedBag:Vector.<MovieClip>;
      
      private var m_btnRecord:SimpleButton;
      
      private var m_btnHangRedBag:SimpleButton;
      
      private var m_btnGetRedBag:SimpleButton;
      
      private var m_btnRedBag:SimpleButton;
      
      private var m_gridRedBag:F_absGrid;
      
      public function MieMieYearRedBagHang()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_txtName = new F_label(m_mainView["fla_txtName"]);
         m_txtNum = new F_label(m_mainView["fla_txtNum"]);
         m_mcPinkBagNum = m_mainView["fla_mcPinkBagNum"];
         m_mcRedBagNum = m_mainView["fla_mcRedBagNum"];
         m_mcHand = m_mainView["fla_mcHand"];
         m_mcHand.stop();
         m_mcHand.visible = false;
         m_btnRecord = m_mainView["fla_btnRecord"];
         m_btnHangRedBag = m_mainView["fla_btnHangRedBag"];
         m_btnGetRedBag = m_mainView["fla_btnGetRedBag"];
         m_gridRedBag = new F_absGrid(1,m_mainView["fla_mcRedBag"]);
         var _loc2_:PropBaseData = GameData.g_propList.getProp(18183);
         _loc2_.curHeapNum = 10;
         m_gridRedBag.addOrUpdateIcon(_loc2_);
         m_btnRedBag = m_mainView["fla_btnGetRedBag1"];
         m_vecRedBag = new Vector.<MovieClip>();
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_vecRedBag.push(m_mainView["fla_mcRedBag" + _loc1_]);
            _loc1_++;
         }
         RegisterEvent();
      }
      
      private function RegisterEvent() : void
      {
         m_btnHangRedBag.addEventListener("click",OnBtnHangRedBagClicked);
         m_btnGetRedBag.addEventListener("click",OnBtnGetRedBagClicked);
         m_btnRecord.addEventListener("click",OnBtnRecordClicked);
         m_btnRedBag.addEventListener("click",OnBtnRedBagClicked);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "MieMieYearRedBag";
         mainViewClass = "MieMieYearRegBagHang";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         DisplayObjectUtils.stopMovieClip(m_mainView);
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         Update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_mainView.x = 200;
         m_mainView.y = 20;
         Update();
      }
      
      private function OnBtnRedBagClicked(param1:MouseEvent) : void
      {
         MieMieYearSend.getPinkBag();
      }
      
      public function Update() : void
      {
         var _loc3_:int = 0;
         if(MieMieYearControl.getInstance().pinkBagData.giveBagFlag == 1)
         {
            m_btnRedBag.filters = [];
            m_btnRedBag.mouseEnabled = true;
         }
         else
         {
            m_btnRedBag.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnRedBag.mouseEnabled = false;
         }
         var _loc1_:Boolean = MieMieYearControl.getInstance().otherKingdomData.playerData.id == GameData.me.id;
         var _loc2_:MieMieYearRedBagTreeData = _loc1_ ? MieMieYearControl.getInstance().selfPlayerTree : MieMieYearControl.getInstance().curPlayerTree;
         if(!_loc2_)
         {
            return;
         }
         if(_loc1_)
         {
            m_mcRedBagNum.visible = true;
            m_mcPinkBagNum.visible = false;
            m_btnGetRedBag.visible = true;
            m_btnHangRedBag.visible = false;
            m_txtNum.text = String(_loc2_.selfBagCnt);
         }
         else
         {
            m_mcRedBagNum.visible = false;
            m_mcPinkBagNum.visible = true;
            m_btnGetRedBag.visible = false;
            m_btnHangRedBag.visible = true;
            m_txtNum.text = String(MieMieYearControl.getInstance().pinkBagData.giveBagCnt);
            if(MieMieYearControl.getInstance().pinkBagData.checkGiveRecord(MieMieYearControl.getInstance().otherKingdomData.playerData.id))
            {
               m_btnHangRedBag.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               m_btnHangRedBag.filters = [];
               m_btnHangRedBag.mouseEnabled = true;
            }
         }
         m_txtName.text = MieMieYearControl.getInstance().otherKingdomData.playerData.name;
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            m_vecRedBag[_loc3_].visible = _loc3_ < _loc2_.selfBagCnt;
            _loc3_++;
         }
      }
      
      private function OnBtnHangRedBagClicked(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(MieMieYearControl.getInstance().pinkBagData.giveBagCnt < 1)
         {
            _loc3_ = "你的爱心不足，可先领取。";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",3);
            _loc2_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         MieMieYearSend.hangPinkBag(MieMieYearControl.getInstance().otherKingdomData.playerData.id);
      }
      
      private function OnBtnGetRedBagClicked(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         if(MieMieYearControl.getInstance().selfPlayerTree.selfBagCnt <= 0)
         {
            _loc4_ = "没有友谊之心可以领取";
            _loc3_ = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
            _loc3_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc3_);
            return;
         }
         var _loc2_:Array = [];
         _loc2_.push([18182,MieMieYearControl.getInstance().selfPlayerTree.selfBagCnt]);
         if(!CommonUtils.checkBagEnoughWithId(_loc2_))
         {
            _loc4_ = "背包空间不足";
            _loc3_ = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
            _loc3_.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_loc3_);
            return;
         }
         MieMieYearSend.getRedBag(MieMieYearControl.getInstance().selfPlayerTree.selfBagCnt);
      }
      
      private function OnBtnRecordClicked(param1:MouseEvent) : void
      {
         MieMieYearControl.getInstance().openPanel(23);
      }
      
      public function HangBagMovie() : void
      {
         var onDispear:* = function(param1:* = null):void
         {
            m_mcHand.visible = false;
            m_mcHand.stop();
            Update();
            MieMieYearControl.getInstance().openPanel(22);
         };
         m_mcHand.visible = true;
         m_mcHand.gotoAndPlay(0);
         m_mcHand.addFrameScript(m_mcHand.totalFrames - 1,onDispear);
      }
   }
}

