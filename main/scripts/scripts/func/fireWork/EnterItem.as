package func.fireWork
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.chaosDemo.ChaosDemoControl;
   import func.fairyLand.FairyLandControl;
   import func.signGift.SignGiftControl;
   import newFunc.iceCreamParty.IceCreamPartyControl;
   import ui.prompt.PromptControl;
   
   public class EnterItem
   {
      
      private static var DATA:Array = ["11月28日","11月28日","11月28日","12月12日","12月12日","12月12日"];
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcRedPoint1:MovieClip;
      
      private var m_txtRedPoint:TextField;
      
      private var m_btn:SimpleButton;
      
      private var m_mcState:MovieClip;
      
      private var m_txtOpenDate:TextField;
      
      public function EnterItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcRedPoint1 = m_content["fla_mcRedPoint1"];
         m_mcRedPoint1.visible = false;
         m_txtRedPoint = m_mcRedPoint1["fla_txtRedPointCounts"];
         m_btn = m_content["fla_btnEnter"];
         m_btn.addEventListener("click",onEnter);
         m_mcState = m_content["fla_mcActivityState"];
         m_mcState.gotoAndStop(1);
         m_mcState.visible = false;
         m_txtOpenDate = m_content["fla_txtOpenDate"];
         m_txtOpenDate.text = DATA[m_index - 1] + "开启";
         m_txtOpenDate.visible = false;
         if(m_index == 4)
         {
         }
      }
      
      private function onEnter(param1:MouseEvent) : void
      {
         switch(m_index - 1)
         {
            case 0:
               FireWorkControl.getInstance().openPanel();
               break;
            case 1:
               IceCreamPartyControl.getInstance().openPanel();
               break;
            case 2:
               FairyLandControl.getInstance().openSuiXuFindPanel();
               break;
            case 3:
               ChaosDemoControl.getInstance().openPanel();
               break;
            case 4:
               SignGiftControl.getInstance().openDisCountPanel();
               break;
            case 5:
               SignGiftControl.getInstance().openPanel();
               break;
            default:
               PromptControl.getInstance().autoDestroyText("活动已结束");
         }
      }
      
      public function update() : void
      {
      }
      
      public function updateRedPoint(param1:int, param2:int) : void
      {
         if(param1 == m_index)
         {
            m_mcRedPoint1.visible = param2 > 0;
            m_txtRedPoint.text = param2;
         }
      }
   }
}

