<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<title>Cadastro de Disciplinas</title>
</head>
<body>
	<br/>
	<div class="conteiner" align="center">
		<h1> Cadastro de Disciplinas </h1>
		<br/>
		<form action="pessoa" method="get">
			<table>
				<tr style="border-bottom: solid white 12px;">
					<td colspan="3">
						<input type="number" min="0" step="1" name="codigo" id="codigo" placeholder="Código" value='<c:out value="${disciplina.codigo }"/>'>
					</td>
					<td>
						<input type="submit" id="botao" value="Buscar" class="btn btn-dark">
					</td>
				</tr>
				<tr style="border-bottom: solid white 12px">
					<td colspan="4">
						<input type="text" name="nome" id="nome" placeholder="Nome" value='<c:out value="${disciplina.nome }"/>'>
					</td>
				</tr>
				<tr style="border-bottom: solid white 12px">
					<td colspan="4">
						<input type="number" min="0" step="1" name="horasSemanais" id="horasSemanais" placeholder="Horas Semanais" value='<c:out value="${disciplina.horasSemanais }"/>'  >
					</td>
				<tr/>
				<tr style="border-bottom: solid white 12px">
					<td colspan="4">
						<input type="number" min="0" step="1" name="qtdeAulas" id="qtdeAulas" placeholder="Quantidade Aulas" value='<c:out value="${disciplina.qtdeAulas }"/>'  >
					</td>
				<tr/>
								<tr>
					<td>
						<input type="submit"
						id="botao" name="botao" value="Inserir"
						class="btn btn-dark">
					</td>								
					<td>
						<input type="submit"
						id="botao" name="botao" value="Atualizar"
						class="btn btn-dark">
					</td>								
					<td>
						<input type="submit"
						id="botao" name="botao" value="Excluir"
						class="btn btn-dark">
					</td>								
					<td>
						<input type="submit"
						id="botao" name="botao" value="Listar"
						class="btn btn-dark">
					</td>								
				</tr>
			</table>
			
			
			<c:forEach var="c" items="${conteudos}">
				<input type="checkbox" id='<c:out value="${c.codigo }"/>'  name="'<c:out value="${c.titulo }"/>' " value="'<c:out value="${c.titulo }"/>' ">
				<label for="'<c:out value="${c.codigo }"/>'" > ${c.titulo}</label><br>
			</c:forEach>
		</form>
	</div>
</body>
</html>