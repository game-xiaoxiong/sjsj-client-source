package func.fixGun
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import ui.mainUI.tigerTreasureBox.ui.StarFlyAnimationMaker;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.baseAnimation.AnimationFlowContainer;
   import utils.baseAnimation.flow.FunctionFlowItem;
   
   public class FixGunFixDrawingPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_btnBigReward:F_button;
      
      private var m_btnlottery:F_button;
      
      private var m_txtPropNum:F_label;
      
      private var m_mcGrid:F_absGrid;
      
      private var paperArr:Array;
      
      private var startPos:Point;
      
      public function FixGunFixDrawingPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc1_:MovieClip = null;
         var _loc2_:TextField = null;
         m_btnBigReward = new F_button(m_content["fla_btnBigReward"] as SimpleButton);
         m_btnlottery = new F_button(m_content["fla_btnLottery"] as SimpleButton);
         m_btnBigReward.addEventListener("click",onBigReward);
         m_btnlottery.addEventListener("click",onLottery);
         m_mcGrid = new F_absGrid(0,m_content["fla_mcGrid"]);
         m_mcGrid.addOrUpdateIconByPropId(18340);
         m_txtPropNum = new F_label(m_content["fla_textPropNum"] as TextField);
         paperArr = [];
         _loc3_ = 0;
         while(_loc3_ < 16)
         {
            _loc4_ = [];
            _loc1_ = m_content["fla_mcBigPaper" + _loc3_]["fla_mcBigPaper"];
            _loc2_ = m_content["fla_mcBigPaper" + _loc3_]["fla_mcBigPaperNum"] as TextField;
            _loc4_.push(_loc1_,_loc2_);
            paperArr.push(_loc4_);
            _loc3_++;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function onBigReward(param1:MouseEvent) : void
      {
         if(FixGunControl.getInstance().cheakBigReward())
         {
            FixGunSend.requestFixGunBigReward();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("集齐16张残页即可打造枪魂");
         }
      }
      
      private function onLottery(param1:MouseEvent) : void
      {
         FixGunSend.requestFixGunLotteryReward();
         startPos = m_btnlottery.button.localToGlobal(new Point(m_btnlottery.width / 2,m_btnlottery.height / 2));
         FixGunControl.playEff = true;
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(FixGunControl.getInstance().cheakBigReward())
         {
            m_btnBigReward.button.filters = null;
         }
         else
         {
            m_btnBigReward.button.filters = ColorTool.FILTER_GREY_COLOR;
         }
         if(FixGunControl.m_propNum < 5)
         {
            m_txtPropNum.htmlText = "<font color=\'#ff0000\'>" + FixGunControl.m_propNum + "</font>/5";
            m_btnlottery.button.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_txtPropNum.htmlText = "<font color=\'#00ff00\'>" + FixGunControl.m_propNum + "</font>/5";
            m_btnlottery.button.filters = null;
         }
         _loc1_ = 0;
         while(_loc1_ < 16)
         {
            _loc2_ = FixGunControl.getInstance().getFragmentTimes(FixGunControl.paperIdArr[_loc1_]);
            paperArr[_loc1_][0].gotoAndStop(_loc1_ + 1);
            if(_loc2_ == 0)
            {
               paperArr[_loc1_][0].visible = false;
               paperArr[_loc1_][1].visible = false;
            }
            else
            {
               paperArr[_loc1_][0].visible = true;
               paperArr[_loc1_][1].visible = true;
            }
            paperArr[_loc1_][1].text = _loc2_.toString();
            _loc1_++;
         }
      }
      
      public function starAnimation(param1:int) : void
      {
         var _loc4_:int = FixGunControl.paperIdArr.indexOf(param1);
         var _loc2_:MovieClip = paperArr[_loc4_][0];
         var _loc6_:Point = _loc2_.localToGlobal(new Point(_loc2_.width / 2,_loc2_.height / 2));
         var _loc5_:AnimationFlowContainer = StarFlyAnimationMaker.getFlyAnimation(startPos,_loc6_,2);
         var _loc3_:FunctionFlowItem = new FunctionFlowItem();
         _loc3_.pushFunction(update);
         _loc5_.addFlow(2,_loc3_);
         _loc5_.start();
         FixGunControl.playEff = false;
      }
   }
}

