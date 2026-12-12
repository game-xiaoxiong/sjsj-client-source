package func.adventureContract
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   import utils.LinkUtils;
   
   public class TaskItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcHad:MovieClip;
      
      private var m_txtDesc:F_label;
      
      private var m_txtProgress:F_label;
      
      private var m_btnGo:F_button;
      
      private var m_grid:F_absGrid;
      
      private var m_data:Object;
      
      private var m_goToType:int;
      
      private var m_goParam:int;
      
      private var m_progress:int;
      
      private var m_state:int;
      
      public function TaskItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_txtDesc = new F_label(m_content["fla_textDesc"] as TextField);
         m_txtProgress = new F_label(m_content["fla_textProgress"] as TextField);
         m_btnGo = new F_button(m_content["fla_btnGo"] as SimpleButton);
         m_btnGo.addEventListener("click",onGo);
         m_grid = new F_absGrid(0,m_content["fla_mcGrid"] as MovieClip);
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         LinkUtils.gotoTask(m_goToType,m_goParam);
         AdventureContractControl.getInstance().closePanel();
      }
      
      public function update(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:Array = AdventureContractControl.getInstance().m_taskList;
         if(_loc4_ != null)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc4_.length)
            {
               if(m_index == _loc4_[_loc3_][0])
               {
                  m_progress = _loc4_[_loc3_][1];
                  m_state = _loc4_[_loc3_][2];
               }
               _loc3_++;
            }
         }
         if(param1 != null)
         {
            _loc2_ = CommonUtils.readRewardArrFromXML(param1["RewardList"]);
            m_grid.addOrUpdateIcon(_loc2_[0]);
            m_txtDesc.text = param1["Desc"];
            m_txtProgress.text = "进度:" + m_progress + "/" + param1["Progress"];
            m_goToType = param1["goType"];
            m_goParam = param1["GoParam"];
            m_btnGo.visible = m_state != 1;
            m_mcHad.visible = m_state == 1;
            if(m_goToType == 0)
            {
               m_btnGo.visible = false;
            }
         }
      }
   }
}

