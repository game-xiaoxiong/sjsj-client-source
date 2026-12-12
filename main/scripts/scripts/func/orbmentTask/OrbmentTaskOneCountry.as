package func.orbmentTask
{
   import control.HintTextControl;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import utils.ColorTool;
   
   public class OrbmentTaskOneCountry extends CommonWindow
   {
      
      private static const BOSS_NAME:Array = ["刘备","孙权","曹操","张角","刘备","孙权","曹操","张角"];
      
      private static const BOSS_CALL:Array = ["汉中白帝刘备","吴国大帝孙权","魏王曹操","群雄首领张角","汉中白帝刘备","吴国大帝孙权","魏王曹操","群雄首领张角"];
      
      private static const COUNTRY_NAME:Array = ["蜀国","吴国","魏国","群雄","蜀国","吴国","魏国","群雄"];
      
      private var m_mcCountryBackGround:MovieClip;
      
      private var m_mcBossHead:MovieClip;
      
      private var m_mcArrow:Vector.<MovieClip>;
      
      private var m_passVec:Vector.<OneCountryPass>;
      
      private var m_isOpen:Boolean = false;
      
      public function OrbmentTaskOneCountry()
      {
         super(null);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         initName();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "OrbmentTaskPanel";
         mainViewClass = "OrbmentTaskPanel_OneCountry_Mc";
         this.hasMask = true;
         exclusiveType = 4;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         refresh();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_isOpen = true;
         this.x = 300;
         this.y = 30;
         readyToUpdateWhenMainData();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_mcCountryBackGround = m_mainView["fla_mcCountryBackGround"] as MovieClip;
         m_mcCountryBackGround.mouseEnabled = false;
         m_mcCountryBackGround.stop();
         m_mcArrow = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_mcArrow.push(m_mainView["fla_mcArrow" + (_loc1_ + 1)] as MovieClip);
            _loc1_++;
         }
         m_passVec = new Vector.<OneCountryPass>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            this.pushMovingObject(m_mainView["fla_mcPass" + (_loc1_ + 1)] as MovieClip);
            m_passVec.push(new OneCountryPass(m_mainView["fla_mcPass" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1));
            _loc1_++;
         }
         m_mcBossHead = m_mainView["fla_mcBossHead"] as MovieClip;
         m_mcBossHead.buttonMode = true;
         m_mcBossHead.stop();
         m_mcBossHead.addEventListener("click",onHeadClick);
      }
      
      private function refresh() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Boolean = false;
         var _loc1_:int = OrbmentTaskModule.getInstance().currentSelectedCountry;
         var _loc3_:int = _loc1_;
         this.m_mcCountryBackGround.gotoAndStop(_loc3_);
         this.m_mcBossHead.gotoAndStop(_loc3_);
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            _loc2_ = OrbmentTaskModule.getInstance().getHasPassByCountryAndIndex(_loc1_,_loc4_ + 1);
            if(_loc2_)
            {
               this.m_mcArrow[_loc4_].filters = null;
            }
            else
            {
               this.m_mcArrow[_loc4_].filters = ColorTool.FILTER_GREY_COLOR;
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            m_passVec[_loc4_].refresh();
            _loc4_++;
         }
      }
      
      override public function windowClose() : void
      {
         m_isOpen = false;
         OrbmentTaskModule.getInstance().backToFirst();
      }
      
      private function onHeadClick(param1:MouseEvent) : void
      {
         var _loc7_:String = null;
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc2_:int = OrbmentTaskModule.getInstance().currentSelectedCountry;
         var _loc3_:Boolean = OrbmentTaskModule.getInstance().getHasPassByCountryAndIndex(_loc2_,4);
         var _loc4_:OneOrbmentTask = OrbmentTaskConfig.getInstance().getOneOrbmentTask(_loc2_);
         var _loc6_:String = _loc4_.getDescribeByIndex(5);
         if(_loc3_)
         {
            _loc7_ = _loc6_;
            _loc5_ = new PromptMsgCanCallBack(_loc7_,"系统提示",4);
            _loc5_.yesLabel = "前往领取";
            _loc5_.noLabel = "取消";
            _loc5_.yesCallBack = OrbmentTaskModule.getInstance().hideOneCountryPanel;
            PromptWindowControl.getInstance().prompt(_loc5_);
         }
         else
         {
            HintTextControl.getInstance().showMsgByIdArg(2802,[BOSS_CALL[_loc2_ - 1]]);
         }
      }
   }
}

