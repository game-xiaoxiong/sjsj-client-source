package func.sportGameThird.ui.subPage
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class rankActivityListItem extends CommonSubUI
   {
      
      private var m_mcRankName:TextField;
      
      private var m_mcRankscore:TextField;
      
      private var m_mcRankNum:MovieClip;
      
      private var m_mcRankNum1:TextField;
      
      private var index:int;
      
      public function rankActivityListItem(param1:DisplayObjectContainer, param2:UIComponent)
      {
         super(param1,param2);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcRankNum = m_content["fla_mcRankNum1"];
         m_mcRankNum.gotoAndStop(1);
         m_mcRankNum.visible = false;
         m_mcRankNum1 = m_content["fla_mcRankNum2"];
         m_mcRankNum1.visible = false;
         m_mcRankName = m_content["fla_mcRankName"];
         m_mcRankscore = m_content["fla_mcRankscore"];
         abs_update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
      
      public function updateData(param1:int, param2:Array) : void
      {
         if(!param2)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         if(param1 < 3)
         {
            if(param1 == 0)
            {
               m_mcRankNum.gotoAndStop(1);
            }
            else if(param1 == 1)
            {
               m_mcRankNum.gotoAndStop(2);
            }
            else
            {
               m_mcRankNum.gotoAndStop(3);
            }
            m_mcRankNum.visible = true;
            m_mcRankNum1.visible = false;
         }
         else
         {
            m_mcRankNum1.text = "第" + (param1 + 1) + "名";
            m_mcRankNum.visible = false;
            m_mcRankNum1.visible = true;
         }
         m_mcRankName.text = param2[1].toString();
         m_mcRankscore.text = param2[2].toString();
      }
   }
}

