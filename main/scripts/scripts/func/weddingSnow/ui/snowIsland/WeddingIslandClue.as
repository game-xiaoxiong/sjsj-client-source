package func.weddingSnow.ui.snowIsland
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import func.clientClue.ClientClueControl;
   import func.clientClue.ClientClueData;
   import ui.commonComponent.CommonPageControl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class WeddingIslandClue extends CommonSubUI
   {
      
      private var m_funcData:ClientClueData;
      
      private var m_clueItem:WeddingClueItem;
      
      private var m_mcBubble:MovieClip;
      
      private var m_pageControl:CommonPageControl;
      
      private var m_txtFindTime:F_label;
      
      public function WeddingIslandClue(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_funcData = ClientClueControl.getInstance().funcData;
         m_mcBubble = m_content["fla_mcBubble"];
         m_mcBubble.visible = false;
         m_pageControl = new CommonPageControl(m_content,m_parentPanel,0);
         m_txtFindTime = new F_label(m_content["fla_txtFindTime"]);
         m_txtFindTime.bold = true;
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_pageControl.pushPageItem(new WeddingClueItem(m_content["fla_mcClue" + _loc1_],m_parentPanel,_loc1_));
            _loc1_++;
         }
         ClientClueControl.getInstance().pushOuterSubUI(1,this);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         m_pageControl.dataLength = m_funcData.showClueStatus.length;
         m_pageControl.abs_update();
         m_txtFindTime.text = m_funcData.leaveFindCnt.toString();
      }
   }
}

