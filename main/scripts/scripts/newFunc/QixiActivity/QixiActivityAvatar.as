package newFunc.QixiActivity
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   
   public class QixiActivityAvatar
   {
      
      private var m_index:int;
      
      private var m_content:MovieClip;
      
      private var m_mcImage:MovieClip;
      
      private var m_mcSelect:MovieClip;
      
      public function QixiActivityAvatar(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_content.mouseEnabled = true;
         m_content.buttonMode = true;
         m_content.mouseChildren = true;
         m_index = param2;
         m_mcSelect = m_content["fla_mcSelsct"];
         m_mcSelect.visible = false;
         m_content.addEventListener("click",onClick);
      }
      
      public function setdata(param1:int) : void
      {
         if(this.m_mcImage && this.m_mcImage.parent)
         {
            this.m_mcImage.parent.removeChild(this.m_mcImage);
            this.m_mcImage = null;
         }
         m_mcImage = Global.g_ResourcesManager.getResForDisObj("QixiImage" + param1) as MovieClip;
         m_mcImage.gotoAndStop(1);
         m_mcImage.mouseEnabled = true;
         m_mcImage.buttonMode = true;
         m_mcImage.mouseChildren = true;
         m_mcImage.addEventListener("click",onClick);
         m_mcImage.x = 0;
         m_mcImage.y = 0;
         m_content.addChild(m_mcImage);
      }
      
      public function showAvatar() : void
      {
         m_mcImage.gotoAndStop(2);
      }
      
      public function unselect() : void
      {
         m_mcSelect.visible = false;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(QixiActivityControl.getInstance().selectId != m_index)
         {
            QixiActivityControl.getInstance().selectId = m_index;
            if(!QixiActivityControl.getInstance().firstSelect || !QixiActivityControl.getInstance().secondSelect)
            {
               if(QixiActivityControl.getInstance().firstSelect && !QixiActivityControl.getInstance().secondSelect)
               {
                  m_mcSelect.visible = true;
                  QixiActivityControl.getInstance().secondSelect = m_index;
                  QixiActivitySend.requestRedLineLink(QixiActivityControl.getInstance().firstSelect,QixiActivityControl.getInstance().secondSelect);
               }
               else if(!QixiActivityControl.getInstance().firstSelect)
               {
                  QixiActivityControl.getInstance().firstSelect = m_index;
                  m_mcSelect.visible = true;
                  trace(QixiActivityControl.getInstance().firstSelect);
               }
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("已选中两人了");
            }
         }
      }
   }
}

