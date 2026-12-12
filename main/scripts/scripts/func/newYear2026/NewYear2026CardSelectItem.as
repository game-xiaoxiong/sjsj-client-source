package func.newYear2026
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class NewYear2026CardSelectItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcSelect:MovieClip;
      
      private var m_txtValue:TextField;
      
      private var m_cardId:int;
      
      public function NewYear2026CardSelectItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcSelect = m_content["fla_mcSelected"];
         m_mcSelect.visible = false;
         m_txtValue = m_content["fla_mcCount"]["fla_txtCount"];
         m_txtValue.text = "0";
         m_cardId = NewYear2026Control.getInstance().FU_CARD[m_index - 1];
         m_content.addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         NewYear2026Control.getInstance().setSelectCardId(m_cardId);
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         if(NewYear2026Control.getInstance()._selectCardId == m_cardId)
         {
            m_mcSelect.visible = true;
         }
         else
         {
            m_mcSelect.visible = false;
         }
         m_txtValue.text = "0";
         var _loc2_:Array = NewYear2026Control.getInstance().m_materialList;
         if(_loc2_.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               _loc1_ = int(_loc2_[_loc3_][0]);
               if(_loc1_ == m_cardId)
               {
                  m_txtValue.text = _loc2_[_loc3_][1];
               }
               _loc3_++;
            }
         }
      }
   }
}

