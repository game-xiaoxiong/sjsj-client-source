package ui.achieve.base
{
   import data.achieveData.AchieveDataModel;
   import data.medal.MedalData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class AchieveMedal extends F_displayPlugin
   {
      
      private var m_medalList:MovieClip;
      
      private var m_medalData:Vector.<MedalData>;
      
      private var m_medalName:F_label;
      
      private var m_medalDesc:F_label;
      
      private var m_medalPro:F_label;
      
      private var m_medalPoint:F_label;
      
      private var m_getAward:F_button;
      
      private var m_type:int;
      
      private var m_id:int;
      
      private var m_desc:String;
      
      private var m_nameVal:String;
      
      private var m_mainName:String;
      
      private var m_point:int;
      
      private var m_prog:int;
      
      private var m_award:String;
      
      public function AchieveMedal(param1:MovieClip)
      {
         super(param1);
         m_medalList = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_medalName = new F_label(m_medalList["fla_textPass"]);
         m_medalDesc = new F_label(m_medalList["fla_textDegree"]);
         m_medalPro = new F_label(m_medalList["fla_textTime"]);
         m_getAward = new F_button(m_medalList["fla_btnEnter"]);
         openInit();
      }
      
      private function onGetClickHandler(param1:MouseEvent) : void
      {
         if(m_medalName.text == m_mainName)
         {
            m_medalName.text = m_nameVal;
            m_medalPro.text = m_prog.toString();
         }
         else
         {
            m_medalName.text = m_mainName;
            m_medalPro.text = m_point.toString();
         }
      }
      
      public function openInit() : void
      {
         initListener();
         m_medalData = AchieveDataModel.getInstance().getMedalList();
      }
      
      private function initListener() : void
      {
         m_getAward.addEventListener("click",onGetClickHandler);
      }
      
      private function removeListener() : void
      {
         m_getAward.removeEventListener("click",onGetClickHandler);
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(!param1)
         {
            destroy();
         }
      }
      
      public function updateMedalInfo(param1:MedalData) : void
      {
         var _loc2_:int = 0;
         m_type = param1.type;
         m_id = param1.Id;
         m_desc = param1.desc;
         m_nameVal = param1.name;
         m_mainName = param1.mainName;
         m_point = param1.point;
         m_prog = param1.prog;
         m_award = param1.award;
         m_medalName.text = m_nameVal;
         m_medalDesc.text = m_desc;
         m_medalPro.text = m_prog.toString();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListener();
      }
   }
}

