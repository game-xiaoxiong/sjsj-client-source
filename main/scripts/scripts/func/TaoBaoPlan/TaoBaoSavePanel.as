package func.TaoBaoPlan
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.saveBitmap.SaveBitmapUtils;
   import ui.commonComponent.CommonWindow;
   import utils.DateManage;
   
   public class TaoBaoSavePanel extends CommonWindow
   {
      
      private var m_mcSave:MovieClip;
      
      private var m_txtName:TextField;
      
      private var m_txtDate:TextField;
      
      private var m_mcShanZi:MovieClip;
      
      private var m_btnSave:SimpleButton;
      
      private var selectPic1:int = -1;
      
      private var selectPic2:int = -1;
      
      private var selectPic3:int = -1;
      
      public function TaoBaoSavePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcSave = m_mainView["fla_mcSave"];
         m_btnFinish = m_mainView["fla_btnSave"];
         m_btnFinish.addEventListener("click",onSave);
         m_mcShanZi = m_mcSave["fla_mcShanZi"];
         m_mcPic1 = m_mcShanZi["fla_mcPic1"];
         m_mcPic1.gotoAndStop(1);
         m_mcPic2 = m_mcShanZi["fla_mcPic2"];
         m_mcPic2.gotoAndStop(1);
         m_mcPic2.visible = false;
         m_mcPic3 = m_mcShanZi["fla_mcPic3"];
         m_mcPic3.gotoAndStop(1);
         m_mcPic3.visible = false;
         m_txtName = m_mcSave["fla_txtName"];
         m_txtName.text = GameData.me.name;
         m_txtDate = m_mcSave["fla_txtDate"];
         var _loc1_:Date = DateManage.getInstance().getTime();
         var _loc2_:String = DateManage.getInstance().getDateStr(_loc1_);
         m_txtDate.text = _loc2_;
      }
      
      private function onSave(param1:MouseEvent) : void
      {
         trace("完成事件============= ");
         SaveBitmapUtils.SaveBitmapPng(m_mcSave,"神将世界");
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:Date = DateManage.getInstance().getTime();
         var _loc4_:String = DateManage.getInstance().getDateStr(_loc1_);
         m_txtDate.text = _loc4_;
         selectPic1 = TaoBaoPlanControl.getInstance().selectPic1;
         selectPic2 = TaoBaoPlanControl.getInstance().selectPic2;
         selectPic3 = TaoBaoPlanControl.getInstance().selectPic3;
         this.resetView();
         var _loc3_:Array = TaoBaoPlanControl.getInstance().m_exchList;
         if(_loc3_.length > 0)
         {
            this.resetView();
            _loc2_ = 0;
            while(_loc2_ < _loc3_.length)
            {
               if(_loc3_[_loc2_][0] == 1)
               {
                  if(_loc3_[_loc2_][1] == selectPic1 + 1)
                  {
                     if(selectPic1 >= 0)
                     {
                        m_mcPic1.gotoAndStop(selectPic1 + 2);
                     }
                  }
               }
               if(_loc3_[_loc2_][0] == 2)
               {
                  if(_loc3_[_loc2_][1] == selectPic2 + 1)
                  {
                     if(selectPic2 >= 0)
                     {
                        m_mcPic2.gotoAndStop(selectPic2 + 1);
                     }
                     m_mcPic2.visible = selectPic2 >= 0;
                  }
               }
               if(_loc3_[_loc2_][0] == 3)
               {
                  if(_loc3_[_loc2_][1] == selectPic3 + 1)
                  {
                     if(selectPic3 >= 0)
                     {
                        m_mcPic3.gotoAndStop(selectPic3 + 1);
                     }
                     m_mcPic3.visible = selectPic3 >= 0;
                  }
               }
               _loc2_++;
            }
         }
      }
      
      private function resetView() : void
      {
         m_mcPic1.gotoAndStop(1);
         m_mcPic2.gotoAndStop(1);
         m_mcPic2.visible = false;
         m_mcPic3.gotoAndStop(1);
         m_mcPic3.visible = false;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TaoBaoPlanPanel";
         mainViewClass = "SJ_TaoBaoPlan_Save";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
   }
}

