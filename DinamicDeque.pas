program DynamicDeque;
uses crt;

type
  { Указатель на узел дека }
  PNode = ^TNode;
  
  { Структура узла дека }
  TNode = record
    data: integer;        { Данные, хранящиеся в узле }
    prev, next: PNode;    { Указатели на предыдущий и следующий узлы }
  end;
  
  { Структура дека (двусторонней очереди) }
  TDeque = record
    front, rear: PNode;   { Указатели на начало (front) и конец (rear) дека }
    size: integer;        { Количество элементов в деке }
  end;

var
  deque: TDeque;          { Основная структура дека }
  choice, x: integer;     { Переменные для выбора меню и временного хранения данных }
  running: boolean;       { Флаг работы программы }
  ch: char;              { Переменная для чтения клавиш }

{ Инициализация дека - устанавливаем пустое состояние }
procedure InitDeque(var d: TDeque);
begin
  d.front := nil;    { Начало дека указывает в никуда }
  d.rear := nil;     { Конец дека указывает в никуда }
  d.size := 0;       { Размер дека равен 0 }
end;

{ Проверка, пуст ли дек }
function IsEmpty(d: TDeque): boolean;
begin
  IsEmpty := (d.front = nil) and (d.rear = nil);
  { Дек пуст, если оба указателя - front и rear - равны nil }
end;

{ Добавление элемента в начало дека }
procedure AddFront(var d: TDeque; value: integer);
var
  newNode: PNode;  { Создаем новый узел }
begin
  new(newNode);    { Выделяем память для нового узла }
  
  { Заполняем поля нового узла }
  newNode^.data := value;   { Сохраняем значение }
  newNode^.prev := nil;     { Перед ним ничего нет (он становится первым) }
  newNode^.next := d.front; { Его следующий элемент - текущее начало дека }
  
  { Если дек был пуст }
  if IsEmpty(d) then
    d.rear := newNode       { То новый элемент является и началом, и концом }
  else
    d.front^.prev := newNode; { Иначе, старый первый элемент теперь ссылается на новый как на предыдущий }
    
  d.front := newNode;      { Новый элемент становится первым в деке }
  d.size := d.size + 1;    { Увеличиваем счетчик элементов }
end;

{ Добавление элемента в конец дека }
procedure AddRear(var d: TDeque; value: integer);
var
  newNode: PNode;  { Создаем новый узел }
begin
  new(newNode);    { Выделяем память для нового узла }
  
  { Заполняем поля нового узла }
  newNode^.data := value;   { Сохраняем значение }
  newNode^.next := nil;     { После него ничего нет (он становится последним) }
  newNode^.prev := d.rear;  { Его предыдущий элемент - текущий конец дека }
  
  { Если дек был пуст }
  if IsEmpty(d) then
    d.front := newNode      { То новый элемент является и началом, и концом }
  else
    d.rear^.next := newNode; { Иначе, старый последний элемент теперь ссылается на новый как на следующий }
    
  d.rear := newNode;       { Новый элемент становится последним в деке }
  d.size := d.size + 1;    { Увеличиваем счетчик элементов }
end;

{ Удаление элемента из начала дека }
function RemoveFront(var d: TDeque): integer;
var
  temp: PNode;    { Временный указатель для удаляемого узла }
  value: integer; { Значение удаляемого элемента }
begin
  { Если дек пуст, возвращаем -1 как признак ошибки }
  if IsEmpty(d) then
  begin
    RemoveFront := -1;
    exit;
  end;
  
  temp := d.front;          { Запоминаем первый элемент }
  value := temp^.data;      { Сохраняем его значение }
  
  { Перенастраиваем указатели }
  d.front := d.front^.next; { Второй элемент становится первым }
  
  { Проверяем, не стал ли дек пустым после удаления }
  if d.front = nil then
    d.rear := nil           { Если да, то конец тоже становится nil }
  else
    d.front^.prev := nil;   { Иначе, у нового первого элемента нет предыдущего }
    
  dispose(temp);            { Освобождаем память удаленного узла }
  d.size := d.size - 1;     { Уменьшаем счетчик элементов }
  RemoveFront := value;     { Возвращаем удаленное значение }
end;

{ Удаление элемента из конца дека }
function RemoveRear(var d: TDeque): integer;
var
  temp: PNode;    { Временный указатель для удаляемого узла }
  value: integer; { Значение удаляемого элемента }
begin
  { Если дек пуст, возвращаем -1 как признак ошибки }
  if IsEmpty(d) then
  begin
    RemoveRear := -1;
    exit;
  end;
  
  temp := d.rear;           { Запоминаем последний элемент }
  value := temp^.data;      { Сохраняем его значение }
  
  { Перенастраиваем указатели }
  d.rear := d.rear^.prev;   { Предпоследний элемент становится последним }
  
  { Проверяем, не стал ли дек пустым после удаления }
  if d.rear = nil then
    d.front := nil          { Если да, то начало тоже становится nil }
  else
    d.rear^.next := nil;    { Иначе, у нового последнего элемента нет следующего }
    
  dispose(temp);            { Освобождаем память удаленного узла }
  d.size := d.size - 1;     { Уменьшаем счетчик элементов }
  RemoveRear := value;      { Возвращаем удаленное значение }
end;


{ Отображение содержимого дека }
procedure DisplayDeque(d: TDeque);
var
  current: PNode;  { Указатель для обхода дека }
  i: integer;
begin
  if IsEmpty(d) then
  begin
    writeln('Дек пуст');
    exit;
  end;
  
  current := d.front;  { Начинаем с первого элемента }

  
  writeln('Содержимое дека (размер: ', d.size, '):');
  write('FRONT -> ');
  
  { Проходим по всем элементам дека }
  while current <> nil do
  begin
    write(current^.data);  { Выводим значение текущего элемента }
    if current^.next <> nil then
      write(' <-> ');      { Разделитель между элементами }
    current := current^.next;  { Переходим к следующему элементу }
    
  end;
  
  writeln(' <- REAR');
end;

{ Очистка дека (удаление всех элементов) }
procedure ClearDeque(var d: TDeque);
var
  value: integer;
begin
  { Пока дек не пуст, удаляем элементы из начала }
  while not IsEmpty(d) do
    value := RemoveFront(d);
  { Значение value не используется, просто удаляем элементы }
end;

{ Отрисовка меню с подсветкой выбранного пункта }
procedure DrawMenu(selected: integer);
begin
  clrscr;  { Очищаем экран }
  
  writeln('=== ДИНАМИЧЕСКИЙ ДЕК (ДВУСТОРОННЯЯ ОЧЕРЕДЬ) ===');
  writeln;
  
  { Отображаем пункты меню с подсветкой выбранного }
  if selected = 1 then write('-> ') else write('   ');
  writeln('1. Добавить элемент в начало');
  
  if selected = 2 then write('-> ') else write('   ');
  writeln('2. Добавить элемент в конец');
  
  if selected = 3 then write('-> ') else write('   ');
  writeln('3. Удалить элемент из начала');
  
  if selected = 4 then write('-> ') else write('   ');
  writeln('4. Удалить элемент из конца');
  
  if selected = 5 then write('-> ') else write('   ');
  writeln('5. Показать весь дек');
  
  if selected = 6 then write('-> ') else write('   ');
  writeln('6. Очистить дек');
  
  if selected = 7 then write('-> ') else write('   ');
  writeln('7. Выход');
  
  writeln;
  writeln('Используйте клавиши W/S для навигации, ENTER для выбора');
  writeln('=================================================');
end;

{ Обработка выбранного пункта меню }
procedure ProcessChoice(choice: integer);
var
  value: integer;
begin
  clrscr;
  writeln('=== ДИНАМИЧЕСКИЙ ДЕК ===');
  writeln;
  
  case choice of
    1: begin  { Добавить элемент в начало }
         write('Введите значение для добавления в начало: ');
         readln(value);
         AddFront(deque, value);
         writeln('Элемент ', value, ' добавлен в начало дека');
       end;
       
    2: begin  { Добавить элемент в конец }
         write('Введите значение для добавления в конец: ');
         readln(value);
         AddRear(deque, value);
         writeln('Элемент ', value, ' добавлен в конец дека');
       end;
       
    3: begin  { Удалить элемент из начала }
         if IsEmpty(deque) then
           writeln('Дек пуст, нечего удалять')
         else
         begin
           value := RemoveFront(deque);
           writeln('Удален элемент из начала: ', value);
         end;
       end;
       
    4: begin  { Удалить элемент из конца }
         if IsEmpty(deque) then
           writeln('Дек пуст, нечего удалять')
         else
         begin
           value := RemoveRear(deque);
           writeln('Удален элемент из конца: ', value);
         end;
       end;
       
    5: begin  { Показать весь дек }
         DisplayDeque(deque);
       end;
       
    6: begin  { Очистить дек }
         ClearDeque(deque);
         writeln('Дек очищен');
       end;
  end;
  
  { Если выбран не выход, ждем нажатия клавиши для возврата в меню }
  if choice in [1..6] then
  begin
    writeln;
    writeln('Нажмите любую клавишу для возврата в меню...');
    readkey;
  end;
end;

{ Основная программа }
begin
  InitDeque(deque);  { Инициализируем дек }
  running := true;   { Устанавливаем флаг работы программы }
  choice := 1;       { Начинаем с первого пункта меню }
  
  { Основной цикл программы }
  while running do
  begin
    DrawMenu(choice);  { Рисуем меню }
    
    ch := readkey;     { Читаем нажатую клавишу }
    
    { Обработка ввода для навигации }
    case upcase(ch) of
      'W': if choice > 1 then choice := choice - 1;  { W - движение вверх по меню }
      'S': if choice < 7 then choice := choice + 1;  { S - движение вниз по меню }
      #13: begin  { Enter - выбор пункта меню }
             if choice = 7 then
               running := false  { Выход из программы }
             else
               ProcessChoice(choice);  { Обработка выбранного пункта }
           end;
      #27: running := false;  { ESC - альтернативный выход из программы }
    end;
  end;
  
  { Освобождение памяти перед выходом }
  ClearDeque(deque);  { Убеждаемся, что вся память освобождена }
  clrscr;
  writeln('Программа завершена. Память освобождена.');
end.