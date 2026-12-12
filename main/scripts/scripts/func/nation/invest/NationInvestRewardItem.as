package func.nation.invest
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.nation.Send;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class NationInvestRewardItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_status:int;
      
      private var m_txtNum:F_label;
      
      private var m_btnGet:F_button;
      
      private var m_mcGot:MovieClip;
      
      private var m_grid:F_absGrid;
      
      public function NationInvestRewardItem(param1:int, param2:MovieClip)
      {
         super();
         m_index = param1 * 10;
         m_content = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtNum = new F_label(m_content["fla_txtNum"] as TextField);
         m_txtNum.text = String(m_index);
         m_btnGet = new F_button(m_content["fla_btnGet"] as SimpleButton);
         m_btnGet.addEventListener("click",onGet);
         m_mcGot = m_content["fla_mcHasGot"] as MovieClip;
         m_grid = new F_absGrid(0,m_content["fla_mcGrid"]);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(18069);
         _loc1_.curHeapNum = 1;
         m_grid.addOrUpdateIcon(_loc1_);
         m_grid.visible = false;
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         if(m_status == -1)
         {
            NationInvestConfirmControl.getInstance().openPanel();
         }
         else
         {
            Send.requestNationInvestGet(m_index);
            m_btnGet.enabled = false;
         }
      }
      
      public function set status(param1:int) : void
      {
         m_status = param1;
         switch(param1 - -1)
         {
            case 0:
            case 3:
               m_btnGet.enabled = true;
               m_btnGet.visible = true;
               m_mcGot.visible = false;
               break;
            case 1:
               m_btnGet.enabled = false;
               m_btnGet.visible = true;
               m_mcGot.visible = false;
               break;
            case 2:
               m_btnGet.visible = false;
               m_mcGot.visible = true;
         }
      }
      
      public function onSetNew() : void
      {
         if(m_index == 100)
         {
            if(NationInvestDataControl.getInstance().iIs_Old_new == 0)
            {
               m_grid.visible = false;
            }
            else
            {
               m_grid.visible = true;
            }
         }
         else
         {
            m_grid.visible = false;
         }
      }
   }
}

