package newFunc.redPacket.yuanBao
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import newFunc.redPacket.RedPacketControl;
   import uiComponent.text.F_label;
   import utils.LinkUtils;
   
   public class YuanBaoTaskItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_txtDesc:F_label;
      
      private var m_btnGo:SimpleButton;
      
      private var m_mcHad:MovieClip;
      
      private var m_data:Object;
      
      public function YuanBaoTaskItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_data = RedPacketControl.getInstance().getTaskDataById(m_index);
         m_txtDesc = new F_label(m_content["fla_txtDesc1"]);
         m_txtDesc.text = m_data["Desc"] + " (0/" + m_data["Progress"] + ")";
         m_btnGo = m_content["fla_btnGo"];
         m_btnGo.addEventListener("click",onGo);
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         LinkUtils.gotoTask(int(m_data["goType"]),int(m_data["GoParam"]));
         RedPacketControl.getInstance().closeYuanBaoTaskPanel();
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         m_btnGo.visible = true;
         m_mcHad.visible = false;
         var _loc1_:Array = RedPacketControl.getInstance().m_yuanbaoTaskList;
         if(_loc1_.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               if(_loc1_[_loc2_][0] == m_index)
               {
                  m_txtDesc.text = m_data["Desc"] + " (" + _loc1_[_loc2_][1] + "/" + m_data["Progress"] + ")";
                  m_btnGo.visible = _loc1_[_loc2_][1] < int(m_data["Progress"]);
                  m_mcHad.visible = _loc1_[_loc2_][2];
               }
               _loc2_++;
            }
         }
      }
   }
}

