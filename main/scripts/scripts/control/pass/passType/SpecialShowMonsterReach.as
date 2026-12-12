package control.pass.passType
{
   import cfg.Global;
   import flash.display.MovieClip;
   import ui.loading.FightLoadingControl;
   import uiComponent.movieClip.F_McNumber;
   import uiComponent.text.F_label;
   import uiComponent.window.ResetUIComponent;
   
   public class SpecialShowMonsterReach extends ResetUIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_totalCount:F_McNumber;
      
      private var m_enteredCount:F_McNumber;
      
      private var m_totalNum:int;
      
      private var m_enteredNum:int;
      
      private var m_mcDes:MovieClip;
      
      private var m_txtLable:F_label;
      
      private var m_strDes:String = "";
      
      public function SpecialShowMonsterReach()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_barType = 0;
         this.m_layer = 7;
         m_resourceList = ["InstanceView"];
         this.closeByEsc = false;
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_MonsterReach_Mc") as MovieClip;
         m_totalCount = new F_McNumber(m_content["fla_mcTotalCount"],FightLoadingControl.RED_NUM_ARR);
         m_enteredCount = new F_McNumber(m_content["fla_mcEnteredCount"],FightLoadingControl.BLUE_NUM_ARR);
         m_mcDes = m_content["fla_mcDes"];
         m_txtLable = new F_label(m_content["fla_txtDes"]);
         m_txtLable.text = "";
         m_mcDes.visible = false;
         this.addChild(m_content);
         m_content.x = 310;
         m_content.y = 395;
         this.setNum();
      }
      
      override public function show() : void
      {
         super.show();
         if(m_startLoad == false)
         {
            startLoad();
            return;
         }
      }
      
      public function setMonsterCount(param1:int, param2:int, param3:String) : void
      {
         m_strDes = param3;
         m_totalNum = param2;
         m_enteredNum = param1;
         this.setNum();
      }
      
      private function setNum() : void
      {
         if(this.m_loadCompleted)
         {
            this.m_totalCount.setNumber(m_totalNum);
            this.m_enteredCount.setNumber(m_enteredNum);
            if(m_strDes == "")
            {
               m_mcDes.visible = true;
            }
            else
            {
               m_mcDes.visible = false;
            }
            m_txtLable.text = m_strDes;
         }
      }
   }
}

